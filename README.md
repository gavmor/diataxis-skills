# diataxis-skills

Agent skills built on the [Diátaxis](https://diataxis.fr) documentation framework.

## Skills

- **documentation-writer**: writes, classifies, audits, and restructures technical documentation as tutorials, how-to guides, reference, and explanation.

## Install

```sh
npx skills add gavmor/diataxis-skills -s documentation-writer
```

Add `-g` to install for your user instead of the current project.

## Updating the Diátaxis texts

`skills/documentation-writer/references/` contains copies of pages from the official [Diátaxis repository](https://github.com/evildmp/diataxis-documentation-framework). To refresh them:

```sh
scripts/sync-references.sh        # from main
scripts/sync-references.sh <ref>  # from a branch, tag, or commit
```

## License

The Diátaxis texts are © Daniele Procida, licensed [CC BY-SA 4.0](skills/documentation-writer/references/LICENSE.rst). The skill text in this repository is shared under the same license.
