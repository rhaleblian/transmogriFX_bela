BELAHOST:=onyx
RSYNC_OPTIONS:=--exclude=build --exclude=tmfx

default:
	# specify a rule explictly.
	cat Makefile

pull:
	rsync -r $(BELAHOST):Bela/projects/tmfx/ src/ $(RSYNC_OPTIONS)

push:
	rsync -r src/ $(BELAHOST):Bela/projects/tmfx/ $(RSYNC_OPTIONS)

