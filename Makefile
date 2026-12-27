CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4825-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4825 demo
grafico:
	./bin/ara4825 grafico assets/grafico.svg
serve:
	./bin/ara4825 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4825 demo
	./bin/ara4825 grafico /tmp/ara4825-grafico.svg
	diff assets/grafico.svg /tmp/ara4825-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4825-bin
clean:
	rm -f bin/ara4825-bin
