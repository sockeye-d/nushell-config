use std *
use themes/catppuccin_mocha.nu
use fish_completer.nu
use coho.nu
use prompt.nu
use gradlew.nu
use flatpak.nu
use dl.nu
use git.nu
use clipboard.nu *
use plasma.nu *
use mkcd.nu
use update.nu
use opam-env.nu
use power.nu
source local.nu

$env.config.show_banner = false
$env.config.buffer_editor = 'micro'
$env.VISUAL = 'micro'
$env.EDITOR = 'micro'
$env.config.table.mode = 'rounded'
$env.config.table.trim = {
  methodology: "wrapping"
  wrapping_try_keep_words: false
}
$env.config.table.missing_value_symbol = ' '
$env.config.filesize.unit = 'binary'
$env.config.render_right_prompt_on_last_line = true
$env.config.table.header_on_separator = true
$env.config.completions.algorithm = 'fuzzy'
$env.config.rm.always_trash = true

alias fg = job unfreeze

# print $"Welcome to nushell,\nbased on the nu language,\nwhere all data is structured!\n\n      nushell is software for adults.\n      Please enter your age below\n(ellie)"
# let age: int = input "Your age: " | into int
# if ($age >= 18) {
# 	print Accepted
# } else {
# 	exit
# }

$env.DFT_PARSE_ERROR_LIMIT = 1000

if $nu.is-login {
	open /etc/locale.conf
	| from csv --noheaders -s '='
	| each { { ($in.column0): ($in.column1) } }
	| into record
	| load-env
}
