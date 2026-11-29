set windows-shell := ["pwsh.exe", "-NoLogo", "-NoProfile", "-Command"]

export UV_PROJECT_ENVIRONMENT := data_local_directory() / "_dev" / "uv" / "envs" / "retool"

[doc("List tasks")]
[group("project")]
default:
    @just --list --unsorted

[doc("Install dependencies")]
[group("project")]
setup:
    uv sync

[doc("Open Retool GUI")]
[group("run")]
gui:
    uv run retoolgui.py

[doc("Run Retool CLI")]
[group("run")]
[positional-arguments]
[script("pwsh.exe", "-NoLogo", "-NoProfile", "-File")]
retool *args:
    uv run retool.py @args

[doc("Update clone lists metadata")]
[group("data")]
update:
    uv run retool.py --update
