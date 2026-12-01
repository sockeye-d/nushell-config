def --wrapped send [...args] {
	dbus-send-json --print-reply --system --dest=org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles ...$args
}

export def "profile list" []: nothing -> string {
	 send org.freedesktop.DBus.Properties.Get string:org.freedesktop.UPower.PowerProfiles string:Profiles | from json | get Profile
}

export def "profile get" []: nothing -> string {
	send org.freedesktop.DBus.Properties.Get string:org.freedesktop.UPower.PowerProfiles string:ActiveProfile | from json
}

export def "profile set" [profile: string@"profile list"]: nothing -> nothing {
	send org.freedesktop.DBus.Properties.Set string:org.freedesktop.UPower.PowerProfiles string:ActiveProfile $"variant:string:($profile)" o> (null-device)
	null
}
