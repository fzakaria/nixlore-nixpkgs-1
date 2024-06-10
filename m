From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: 2.2.2 -> 2.2.3
Date: Mon, 10 Jun 2024 00:16:33 +0000
Message-ID: <318545.c2156918611@nixpkgs.nixlore.dev>
In-Reply-To: <318545@nixpkgs.nixlore.dev>
References: <318545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318545#issuecomment-2156918611
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Here's the full log from 2.2.2:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing unittest-check-hook
Using unittestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/4hiqlz5jjwmcqaqjsfpv8cp4f98nwmfn-source
source root is source/paperwork-backend
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/paperwork-backend/tests/tests_util.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/z6xczdjc846agy2g28x6ggjrslblgsw2-abcebfe9714644d4e259e53b10e0e9417b5b864f.patch
patching file src/paperwork_backend/guesswork/label/sklearn/__init__.py
patching file src/paperwork_backend/model/fake.py
applying patch /nix/store/22j6jmn6m6wh0sqkg8js8bi9n7f84wxa-flaky_test.patch
patching file tests/docimport/tests_converted.py
patching script interpreter paths in ../tools
../tools/merge_authors_json.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3"
../tools/l10n_compile.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash"
../tools/l10n_extract.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/306znyj77fv49kwnkpxmb0j2znqpa8bj-bash-5.2p26/bin/bash"
../tools/plugin-grapher/setup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3"
../tools/labelgenerator/setup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3"
../tools/get_git_authors.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3"
../tools/docgenerator/setup.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/bin/python3"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing pypaBuildPhase
/build/source/paperwork-backend/../tools/l10n_compile.sh \
	"/build/source/paperwork-backend/l10n" \
	"/build/source/paperwork-backend/src/paperwork_backend/l10n" \
	"paperwork_backend"
/build/source/paperwork-backend/l10n/de.po --> /build/source/paperwork-backend/src/paperwork_backend/l10n/out/de/LC_MESSAGES/paperwork_backend.mo
/build/source/paperwork-backend/l10n/es.po --> /build/source/paperwork-backend/src/paperwork_backend/l10n/out/es/LC_MESSAGES/paperwork_backend.mo
/build/source/paperwork-backend/l10n/fr.po --> /build/source/paperwork-backend/src/paperwork_backend/l10n/out/fr/LC_MESSAGES/paperwork_backend.mo
/build/source/paperwork-backend/l10n/oc.po --> /build/source/paperwork-backend/src/paperwork_backend/l10n/out/oc/LC_MESSAGES/paperwork_backend.mo
/build/source/paperwork-backend/l10n/uk.po --> /build/source/paperwork-backend/src/paperwork_backend/l10n/out/uk/LC_MESSAGES/paperwork_backend.mo
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.2.2
Including all tracked files automatically
Creating a wheel...
[1m* Getting build dependencies for wheel...[0m
/nix/store/5qvz0zfvki832diwrww31l5a1s6wy6jz-python3.11-setuptools-scm-8.0.4/lib/python3.11/site-packages/setuptools_scm/_integration/pyproject_reading.py:59: UserWarning: pyproject.toml: at [tool.setuptools_scm]
ignoring value relative_to='__file__' as its always relative to the config file
  warnings.warn(
running egg_info
creating src/paperwork_backend.egg-info
writing src/paperwork_backend.egg-info/PKG-INFO
writing dependency_links to src/paperwork_backend.egg-info/dependency_links.txt
writing requirements to src/paperwork_backend.egg-info/requires.txt
writing top-level names to src/paperwork_backend.egg-info/top_level.txt
writing manifest file 'src/paperwork_backend.egg-info/SOURCES.txt'
reading manifest file 'src/paperwork_backend.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.json' under directory 'src'
adding license file 'LICENSE'
writing manifest file 'src/paperwork_backend.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/5qvz0zfvki832diwrww31l5a1s6wy6jz-python3.11-setuptools-scm-8.0.4/lib/python3.11/site-packages/setuptools_scm/_integration/pyproject_reading.py:59: UserWarning: pyproject.toml: at [tool.setuptools_scm]
ignoring value relative_to='__file__' as its always relative to the config file
  warnings.warn(
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/paperwork_backend
copying src/paperwork_backend/app.py -> build/lib/paperwork_backend
copying src/paperwork_backend/util.py -> build/lib/paperwork_backend
copying src/paperwork_backend/__init__.py -> build/lib/paperwork_backend
copying src/paperwork_backend/sync.py -> build/lib/paperwork_backend
copying src/paperwork_backend/_version.py -> build/lib/paperwork_backend
copying src/paperwork_backend/doctracker.py -> build/lib/paperwork_backend
copying src/paperwork_backend/deps.py -> build/lib/paperwork_backend
copying src/paperwork_backend/datadirhandler.py -> build/lib/paperwork_backend
copying src/paperwork_backend/pagetracker.py -> build/lib/paperwork_backend
copying src/paperwork_backend/pyocr.py -> build/lib/paperwork_backend
creating build/lib/paperwork_backend/pageedit
copying src/paperwork_backend/pageedit/__init__.py -> build/lib/paperwork_backend/pageedit
copying src/paperwork_backend/pageedit/pageeditor.py -> build/lib/paperwork_backend/pageedit
creating build/lib/paperwork_backend/authors
copying src/paperwork_backend/authors/translators.py -> build/lib/paperwork_backend/authors
copying src/paperwork_backend/authors/__init__.py -> build/lib/paperwork_backend/authors
creating build/lib/paperwork_backend/beacon
copying src/paperwork_backend/beacon/update.py -> build/lib/paperwork_backend/beacon
copying src/paperwork_backend/beacon/__init__.py -> build/lib/paperwork_backend/beacon
creating build/lib/paperwork_backend/imgedit
copying src/paperwork_backend/imgedit/color.py -> build/lib/paperwork_backend/imgedit
copying src/paperwork_backend/imgedit/crop.py -> build/lib/paperwork_backend/imgedit
copying src/paperwork_backend/imgedit/__init__.py -> build/lib/paperwork_backend/imgedit
copying src/paperwork_backend/imgedit/rotate.py -> build/lib/paperwork_backend/imgedit
creating build/lib/paperwork_backend/guesswork
copying src/paperwork_backend/guesswork/__init__.py -> build/lib/paperwork_backend/guesswork
creating build/lib/paperwork_backend/i18n
copying src/paperwork_backend/i18n/__init__.py -> build/lib/paperwork_backend/i18n
copying src/paperwork_backend/i18n/pycountry.py -> build/lib/paperwork_backend/i18n
copying src/paperwork_backend/i18n/scanner.py -> build/lib/paperwork_backend/i18n
creating build/lib/paperwork_backend/l10n
copying src/paperwork_backend/l10n/__init__.py -> build/lib/paperwork_backend/l10n
creating build/lib/paperwork_backend/docimport
copying src/paperwork_backend/docimport/img.py -> build/lib/paperwork_backend/docimport
copying src/paperwork_backend/docimport/__init__.py -> build/lib/paperwork_backend/docimport
copying src/paperwork_backend/docimport/converted.py -> build/lib/paperwork_backend/docimport
copying src/paperwork_backend/docimport/pdf.py -> build/lib/paperwork_backend/docimport
creating build/lib/paperwork_backend/index
copying src/paperwork_backend/index/whoosh.py -> build/lib/paperwork_backend/index
copying src/paperwork_backend/index/__init__.py -> build/lib/paperwork_backend/index
creating build/lib/paperwork_backend/pillow
copying src/paperwork_backend/pillow/__init__.py -> build/lib/paperwork_backend/pillow
copying src/paperwork_backend/pillow/pdf.py -> build/lib/paperwork_backend/pillow
creating build/lib/paperwork_backend/model
copying src/paperwork_backend/model/extra_text.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/hocr.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/img.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/util.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/labels.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/__init__.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/fake.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/converted.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/workdir.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/pdf.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/thumbnail.py -> build/lib/paperwork_backend/model
copying src/paperwork_backend/model/img_overlay.py -> build/lib/paperwork_backend/model
creating build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/img.py -> build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/__init__.py -> build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/generic.py -> build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/pillowfight.py -> build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/pdf.py -> build/lib/paperwork_backend/docexport
copying src/paperwork_backend/docexport/automatic.py -> build/lib/paperwork_backend/docexport
creating build/lib/paperwork_backend/docscan
copying src/paperwork_backend/docscan/scan2doc.py -> build/lib/paperwork_backend/docscan
copying src/paperwork_backend/docscan/autoselect_scanner.py -> build/lib/paperwork_backend/docscan
copying src/paperwork_backend/docscan/__init__.py -> build/lib/paperwork_backend/docscan
copying src/paperwork_backend/docscan/fake.py -> build/lib/paperwork_backend/docscan
copying src/paperwork_backend/docscan/libinsane.py -> build/lib/paperwork_backend/docscan
creating build/lib/paperwork_backend/converter
copying src/paperwork_backend/converter/__init__.py -> build/lib/paperwork_backend/converter
copying src/paperwork_backend/converter/libreoffice.py -> build/lib/paperwork_backend/converter
creating build/lib/paperwork_backend/cairo
copying src/paperwork_backend/cairo/cache.py -> build/lib/paperwork_backend/cairo
copying src/paperwork_backend/cairo/blur.py -> build/lib/paperwork_backend/cairo
copying src/paperwork_backend/cairo/__init__.py -> build/lib/paperwork_backend/cairo
copying src/paperwork_backend/cairo/pillow.py -> build/lib/paperwork_backend/cairo
copying src/paperwork_backend/cairo/poppler.py -> build/lib/paperwork_backend/cairo
creating build/lib/paperwork_backend/chkworkdir
copying src/paperwork_backend/chkworkdir/__init__.py -> build/lib/paperwork_backend/chkworkdir
copying src/paperwork_backend/chkworkdir/file_at_workdir_root.py -> build/lib/paperwork_backend/chkworkdir
copying src/paperwork_backend/chkworkdir/empty_doc.py -> build/lib/paperwork_backend/chkworkdir
copying src/paperwork_backend/chkworkdir/corrupted_page_map.py -> build/lib/paperwork_backend/chkworkdir
copying src/paperwork_backend/chkworkdir/label_color.py -> build/lib/paperwork_backend/chkworkdir
creating build/lib/paperwork_backend/poppler
copying src/paperwork_backend/poppler/file.py -> build/lib/paperwork_backend/poppler
copying src/paperwork_backend/poppler/__init__.py -> build/lib/paperwork_backend/poppler
copying src/paperwork_backend/poppler/memory.py -> build/lib/paperwork_backend/poppler
creating build/lib/paperwork_backend/guesswork/label
copying src/paperwork_backend/guesswork/label/__init__.py -> build/lib/paperwork_backend/guesswork/label
creating build/lib/paperwork_backend/guesswork/orientation
copying src/paperwork_backend/guesswork/orientation/__init__.py -> build/lib/paperwork_backend/guesswork/orientation
copying src/paperwork_backend/guesswork/orientation/pyocr.py -> build/lib/paperwork_backend/guesswork/orientation
creating build/lib/paperwork_backend/guesswork/ocr
copying src/paperwork_backend/guesswork/ocr/__init__.py -> build/lib/paperwork_backend/guesswork/ocr
copying src/paperwork_backend/guesswork/ocr/pyocr.py -> build/lib/paperwork_backend/guesswork/ocr
creating build/lib/paperwork_backend/guesswork/color
copying src/paperwork_backend/guesswork/color/libpillowfight.py -> build/lib/paperwork_backend/guesswork/color
copying src/paperwork_backend/guesswork/color/__init__.py -> build/lib/paperwork_backend/guesswork/color
creating build/lib/paperwork_backend/guesswork/cropping
copying src/paperwork_backend/guesswork/cropping/libpillowfight.py -> build/lib/paperwork_backend/guesswork/cropping
copying src/paperwork_backend/guesswork/cropping/__init__.py -> build/lib/paperwork_backend/guesswork/cropping
copying src/paperwork_backend/guesswork/cropping/calibration.py -> build/lib/paperwork_backend/guesswork/cropping
creating build/lib/paperwork_backend/guesswork/label/sklearn
copying src/paperwork_backend/guesswork/label/sklearn/gaussian_with_hashes.py -> build/lib/paperwork_backend/guesswork/label/sklearn
copying src/paperwork_backend/guesswork/label/sklearn/__init__.py -> build/lib/paperwork_backend/guesswork/label/sklearn
copying src/paperwork_backend/guesswork/label/sklearn/compute_threshold.py -> build/lib/paperwork_backend/guesswork/label/sklearn
copying src/paperwork_backend/guesswork/label/sklearn/compute_backlog.py -> build/lib/paperwork_backend/guesswork/label/sklearn
creating build/lib/paperwork_backend/l10n/out
copying src/paperwork_backend/l10n/out/__init__.py -> build/lib/paperwork_backend/l10n/out
creating build/lib/paperwork_backend/l10n/out/oc
copying src/paperwork_backend/l10n/out/oc/__init__.py -> build/lib/paperwork_backend/l10n/out/oc
creating build/lib/paperwork_backend/l10n/out/es
copying src/paperwork_backend/l10n/out/es/__init__.py -> build/lib/paperwork_backend/l10n/out/es
creating build/lib/paperwork_backend/l10n/out/de
copying src/paperwork_backend/l10n/out/de/__init__.py -> build/lib/paperwork_backend/l10n/out/de
creating build/lib/paperwork_backend/l10n/out/uk
copying src/paperwork_backend/l10n/out/uk/__init__.py -> build/lib/paperwork_backend/l10n/out/uk
creating build/lib/paperwork_backend/l10n/out/fr
copying src/paperwork_backend/l10n/out/fr/__init__.py -> build/lib/paperwork_backend/l10n/out/fr
creating build/lib/paperwork_backend/l10n/out/oc/LC_MESSAGES
copying src/paperwork_backend/l10n/out/oc/LC_MESSAGES/__init__.py -> build/lib/paperwork_backend/l10n/out/oc/LC_MESSAGES
creating build/lib/paperwork_backend/l10n/out/es/LC_MESSAGES
copying src/paperwork_backend/l10n/out/es/LC_MESSAGES/__init__.py -> build/lib/paperwork_backend/l10n/out/es/LC_MESSAGES
creating build/lib/paperwork_backend/l10n/out/de/LC_MESSAGES
copying src/paperwork_backend/l10n/out/de/LC_MESSAGES/__init__.py -> build/lib/paperwork_backend/l10n/out/de/LC_MESSAGES
creating build/lib/paperwork_backend/l10n/out/uk/LC_MESSAGES
copying src/paperwork_backend/l10n/out/uk/LC_MESSAGES/__init__.py -> build/lib/paperwork_backend/l10n/out/uk/LC_MESSAGES
creating build/lib/paperwork_backend/l10n/out/fr/LC_MESSAGES
copying src/paperwork_backend/l10n/out/fr/LC_MESSAGES/__init__.py -> build/lib/paperwork_backend/l10n/out/fr/LC_MESSAGES
running egg_info
writing src/paperwork_backend.egg-info/PKG-INFO
writing dependency_links to src/paperwork_backend.egg-info/dependency_links.txt
writing requirements to src/paperwork_backend.egg-info/requires.txt
writing top-level names to src/paperwork_backend.egg-info/top_level.txt
reading manifest file 'src/paperwork_backend.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching '*.json' under directory 'src'
adding license file 'LICENSE'
writing manifest file 'src/paperwork_backend.egg-info/SOURCES.txt'
copying src/paperwork_backend/authors/Makefile -> build/lib/paperwork_backend/authors
copying src/paperwork_backend/l10n/out/oc/LC_MESSAGES/paperwork_backend.mo -> build/lib/paperwork_backend/l10n/out/oc/LC_MESSAGES
copying src/paperwork_backend/l10n/out/es/LC_MESSAGES/paperwork_backend.mo -> build/lib/paperwork_backend/l10n/out/es/LC_MESSAGES
copying src/paperwork_backend/l10n/out/de/LC_MESSAGES/paperwork_backend.mo -> build/lib/paperwork_backend/l10n/out/de/LC_MESSAGES
copying src/paperwork_backend/l10n/out/uk/LC_MESSAGES/paperwork_backend.mo -> build/lib/paperwork_backend/l10n/out/uk/LC_MESSAGES
copying src/paperwork_backend/l10n/out/fr/LC_MESSAGES/paperwork_backend.mo -> build/lib/paperwork_backend/l10n/out/fr/LC_MESSAGES
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/pageedit
copying build/lib/paperwork_backend/pageedit/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/pageedit
copying build/lib/paperwork_backend/pageedit/pageeditor.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/pageedit
creating build/bdist.linux-x86_64/wheel/paperwork_backend/authors
copying build/lib/paperwork_backend/authors/translators.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/authors
copying build/lib/paperwork_backend/authors/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/authors
copying build/lib/paperwork_backend/authors/Makefile -> build/bdist.linux-x86_64/wheel/paperwork_backend/authors
creating build/bdist.linux-x86_64/wheel/paperwork_backend/beacon
copying build/lib/paperwork_backend/beacon/update.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/beacon
copying build/lib/paperwork_backend/beacon/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/beacon
creating build/bdist.linux-x86_64/wheel/paperwork_backend/imgedit
copying build/lib/paperwork_backend/imgedit/color.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/imgedit
copying build/lib/paperwork_backend/imgedit/crop.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/imgedit
copying build/lib/paperwork_backend/imgedit/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/imgedit
copying build/lib/paperwork_backend/imgedit/rotate.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/imgedit
copying build/lib/paperwork_backend/app.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
copying build/lib/paperwork_backend/util.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label
copying build/lib/paperwork_backend/guesswork/label/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label/sklearn
copying build/lib/paperwork_backend/guesswork/label/sklearn/gaussian_with_hashes.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label/sklearn
copying build/lib/paperwork_backend/guesswork/label/sklearn/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label/sklearn
copying build/lib/paperwork_backend/guesswork/label/sklearn/compute_threshold.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label/sklearn
copying build/lib/paperwork_backend/guesswork/label/sklearn/compute_backlog.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/label/sklearn
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/orientation
copying build/lib/paperwork_backend/guesswork/orientation/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/orientation
copying build/lib/paperwork_backend/guesswork/orientation/pyocr.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/orientation
copying build/lib/paperwork_backend/guesswork/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/ocr
copying build/lib/paperwork_backend/guesswork/ocr/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/ocr
copying build/lib/paperwork_backend/guesswork/ocr/pyocr.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/ocr
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/color
copying build/lib/paperwork_backend/guesswork/color/libpillowfight.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/color
copying build/lib/paperwork_backend/guesswork/color/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/color
creating build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/cropping
copying build/lib/paperwork_backend/guesswork/cropping/libpillowfight.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/cropping
copying build/lib/paperwork_backend/guesswork/cropping/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/cropping
copying build/lib/paperwork_backend/guesswork/cropping/calibration.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/guesswork/cropping
creating build/bdist.linux-x86_64/wheel/paperwork_backend/i18n
copying build/lib/paperwork_backend/i18n/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/i18n
copying build/lib/paperwork_backend/i18n/pycountry.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/i18n
copying build/lib/paperwork_backend/i18n/scanner.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/i18n
copying build/lib/paperwork_backend/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out
copying build/lib/paperwork_backend/l10n/out/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/oc
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/oc/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/oc/LC_MESSAGES/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/oc/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/oc/LC_MESSAGES/paperwork_backend.mo -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/oc/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/oc/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/oc
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/es
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/es/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/es/LC_MESSAGES/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/es/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/es/LC_MESSAGES/paperwork_backend.mo -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/es/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/es/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/es
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/de
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/de/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/de/LC_MESSAGES/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/de/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/de/LC_MESSAGES/paperwork_backend.mo -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/de/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/de/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/de
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/uk
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/uk/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/uk/LC_MESSAGES/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/uk/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/uk/LC_MESSAGES/paperwork_backend.mo -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/uk/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/uk/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/uk
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/fr
creating build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/fr/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/fr/LC_MESSAGES/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/fr/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/fr/LC_MESSAGES/paperwork_backend.mo -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/fr/LC_MESSAGES
copying build/lib/paperwork_backend/l10n/out/fr/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n/out/fr
copying build/lib/paperwork_backend/l10n/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/l10n
creating build/bdist.linux-x86_64/wheel/paperwork_backend/docimport
copying build/lib/paperwork_backend/docimport/img.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docimport
copying build/lib/paperwork_backend/docimport/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docimport
copying build/lib/paperwork_backend/docimport/converted.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docimport
copying build/lib/paperwork_backend/docimport/pdf.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docimport
copying build/lib/paperwork_backend/sync.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/index
copying build/lib/paperwork_backend/index/whoosh.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/index
copying build/lib/paperwork_backend/index/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/index
creating build/bdist.linux-x86_64/wheel/paperwork_backend/pillow
copying build/lib/paperwork_backend/pillow/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/pillow
copying build/lib/paperwork_backend/pillow/pdf.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/pillow
copying build/lib/paperwork_backend/_version.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
copying build/lib/paperwork_backend/doctracker.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
copying build/lib/paperwork_backend/deps.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
copying build/lib/paperwork_backend/datadirhandler.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/extra_text.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/hocr.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/img.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/util.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/labels.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/fake.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/converted.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/workdir.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/pdf.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/thumbnail.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
copying build/lib/paperwork_backend/model/img_overlay.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/model
creating build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/img.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/generic.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/pillowfight.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/pdf.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/docexport/automatic.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docexport
copying build/lib/paperwork_backend/pagetracker.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
copying build/lib/paperwork_backend/docscan/scan2doc.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
copying build/lib/paperwork_backend/docscan/autoselect_scanner.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
copying build/lib/paperwork_backend/docscan/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
copying build/lib/paperwork_backend/docscan/fake.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
copying build/lib/paperwork_backend/docscan/libinsane.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/docscan
creating build/bdist.linux-x86_64/wheel/paperwork_backend/converter
copying build/lib/paperwork_backend/converter/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/converter
copying build/lib/paperwork_backend/converter/libreoffice.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/converter
creating build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/cairo/cache.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/cairo/blur.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/cairo/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/cairo/pillow.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/cairo/poppler.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/cairo
copying build/lib/paperwork_backend/pyocr.py -> build/bdist.linux-x86_64/wheel/paperwork_backend
creating build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
copying build/lib/paperwork_backend/chkworkdir/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
copying build/lib/paperwork_backend/chkworkdir/file_at_workdir_root.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
copying build/lib/paperwork_backend/chkworkdir/empty_doc.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
copying build/lib/paperwork_backend/chkworkdir/corrupted_page_map.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
copying build/lib/paperwork_backend/chkworkdir/label_color.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/chkworkdir
creating build/bdist.linux-x86_64/wheel/paperwork_backend/poppler
copying build/lib/paperwork_backend/poppler/file.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/poppler
copying build/lib/paperwork_backend/poppler/__init__.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/poppler
copying build/lib/paperwork_backend/poppler/memory.py -> build/bdist.linux-x86_64/wheel/paperwork_backend/poppler
running install_egg_info
Copying src/paperwork_backend.egg-info to build/bdist.linux-x86_64/wheel/paperwork_backend-2.2.2-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/paperwork_backend-2.2.2.dist-info/WHEEL
creating '/build/source/paperwork-backend/dist/.tmp-82qbqcqd/paperwork_backend-2.2.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'paperwork_backend/__init__.py'
adding 'paperwork_backend/_version.py'
adding 'paperwork_backend/app.py'
adding 'paperwork_backend/datadirhandler.py'
adding 'paperwork_backend/deps.py'
adding 'paperwork_backend/doctracker.py'
adding 'paperwork_backend/pagetracker.py'
adding 'paperwork_backend/pyocr.py'
adding 'paperwork_backend/sync.py'
adding 'paperwork_backend/util.py'
adding 'paperwork_backend/authors/Makefile'
adding 'paperwork_backend/authors/__init__.py'
adding 'paperwork_backend/authors/translators.py'
adding 'paperwork_backend/beacon/__init__.py'
adding 'paperwork_backend/beacon/update.py'
adding 'paperwork_backend/cairo/__init__.py'
adding 'paperwork_backend/cairo/blur.py'
adding 'paperwork_backend/cairo/cache.py'
adding 'paperwork_backend/cairo/pillow.py'
adding 'paperwork_backend/cairo/poppler.py'
adding 'paperwork_backend/chkworkdir/__init__.py'
adding 'paperwork_backend/chkworkdir/corrupted_page_map.py'
adding 'paperwork_backend/chkworkdir/empty_doc.py'
adding 'paperwork_backend/chkworkdir/file_at_workdir_root.py'
adding 'paperwork_backend/chkworkdir/label_color.py'
adding 'paperwork_backend/converter/__init__.py'
adding 'paperwork_backend/converter/libreoffice.py'
adding 'paperwork_backend/docexport/__init__.py'
adding 'paperwork_backend/docexport/automatic.py'
adding 'paperwork_backend/docexport/generic.py'
adding 'paperwork_backend/docexport/img.py'
adding 'paperwork_backend/docexport/pdf.py'
adding 'paperwork_backend/docexport/pillowfight.py'
adding 'paperwork_backend/docimport/__init__.py'
adding 'paperwork_backend/docimport/converted.py'
adding 'paperwork_backend/docimport/img.py'
adding 'paperwork_backend/docimport/pdf.py'
adding 'paperwork_backend/docscan/__init__.py'
adding 'paperwork_backend/docscan/autoselect_scanner.py'
adding 'paperwork_backend/docscan/fake.py'
adding 'paperwork_backend/docscan/libinsane.py'
adding 'paperwork_backend/docscan/scan2doc.py'
adding 'paperwork_backend/guesswork/__init__.py'
adding 'paperwork_backend/guesswork/color/__init__.py'
adding 'paperwork_backend/guesswork/color/libpillowfight.py'
adding 'paperwork_backend/guesswork/cropping/__init__.py'
adding 'paperwork_backend/guesswork/cropping/calibration.py'
adding 'paperwork_backend/guesswork/cropping/libpillowfight.py'
adding 'paperwork_backend/guesswork/label/__init__.py'
adding 'paperwork_backend/guesswork/label/sklearn/__init__.py'
adding 'paperwork_backend/guesswork/label/sklearn/compute_backlog.py'
adding 'paperwork_backend/guesswork/label/sklearn/compute_threshold.py'
adding 'paperwork_backend/guesswork/label/sklearn/gaussian_with_hashes.py'
adding 'paperwork_backend/guesswork/ocr/__init__.py'
adding 'paperwork_backend/guesswork/ocr/pyocr.py'
adding 'paperwork_backend/guesswork/orientation/__init__.py'
adding 'paperwork_backend/guesswork/orientation/pyocr.py'
adding 'paperwork_backend/i18n/__init__.py'
adding 'paperwork_backend/i18n/pycountry.py'
adding 'paperwork_backend/i18n/scanner.py'
adding 'paperwork_backend/imgedit/__init__.py'
adding 'paperwork_backend/imgedit/color.py'
adding 'paperwork_backend/imgedit/crop.py'
adding 'paperwork_backend/imgedit/rotate.py'
adding 'paperwork_backend/index/__init__.py'
adding 'paperwork_backend/index/whoosh.py'
adding 'paperwork_backend/l10n/__init__.py'
adding 'paperwork_backend/l10n/out/__init__.py'
adding 'paperwork_backend/l10n/out/de/__init__.py'
adding 'paperwork_backend/l10n/out/de/LC_MESSAGES/__init__.py'
adding 'paperwork_backend/l10n/out/de/LC_MESSAGES/paperwork_backend.mo'
adding 'paperwork_backend/l10n/out/es/__init__.py'
adding 'paperwork_backend/l10n/out/es/LC_MESSAGES/__init__.py'
adding 'paperwork_backend/l10n/out/es/LC_MESSAGES/paperwork_backend.mo'
adding 'paperwork_backend/l10n/out/fr/__init__.py'
adding 'paperwork_backend/l10n/out/fr/LC_MESSAGES/__init__.py'
adding 'paperwork_backend/l10n/out/fr/LC_MESSAGES/paperwork_backend.mo'
adding 'paperwork_backend/l10n/out/oc/__init__.py'
adding 'paperwork_backend/l10n/out/oc/LC_MESSAGES/__init__.py'
adding 'paperwork_backend/l10n/out/oc/LC_MESSAGES/paperwork_backend.mo'
adding 'paperwork_backend/l10n/out/uk/__init__.py'
adding 'paperwork_backend/l10n/out/uk/LC_MESSAGES/__init__.py'
adding 'paperwork_backend/l10n/out/uk/LC_MESSAGES/paperwork_backend.mo'
adding 'paperwork_backend/model/__init__.py'
adding 'paperwork_backend/model/converted.py'
adding 'paperwork_backend/model/extra_text.py'
adding 'paperwork_backend/model/fake.py'
adding 'paperwork_backend/model/hocr.py'
adding 'paperwork_backend/model/img.py'
adding 'paperwork_backend/model/img_overlay.py'
adding 'paperwork_backend/model/labels.py'
adding 'paperwork_backend/model/pdf.py'
adding 'paperwork_backend/model/thumbnail.py'
adding 'paperwork_backend/model/util.py'
adding 'paperwork_backend/model/workdir.py'
adding 'paperwork_backend/pageedit/__init__.py'
adding 'paperwork_backend/pageedit/pageeditor.py'
adding 'paperwork_backend/pillow/__init__.py'
adding 'paperwork_backend/pillow/pdf.py'
adding 'paperwork_backend/poppler/__init__.py'
adding 'paperwork_backend/poppler/file.py'
adding 'paperwork_backend/poppler/memory.py'
adding 'paperwork_backend-2.2.2.dist-info/LICENSE'
adding 'paperwork_backend-2.2.2.dist-info/METADATA'
adding 'paperwork_backend-2.2.2.dist-info/WHEEL'
adding 'paperwork_backend-2.2.2.dist-info/top_level.txt'
adding 'paperwork_backend-2.2.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mpaperwork_backend-2.2.2-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperwork_backend-2.2.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed paperwork_backend-2.2.2-py3-none-any.whl
Finished executing pypaInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2
checking for references to /build/ in /nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2...
patching script interpreter paths in /nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2
stripping (with command strip and flags -S -p) in  /nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/wzsg3vyny1gsvrm6lslnmfv01p2qjg5z-python3.11-paperwork-backend-2.2.2-dist
checking for references to /build/ in /nix/store/wzsg3vyny1gsvrm6lslnmfv01p2qjg5z-python3.11-paperwork-backend-2.2.2-dist...
patching script interpreter paths in /nix/store/wzsg3vyny1gsvrm6lslnmfv01p2qjg5z-python3.11-paperwork-backend-2.2.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "unittestCheckPhase" }
Running phase: unittestCheckPhase
Executing unittestCheckPhase
127.0.0.1 - - [10/Jun/2024 00:14:27] "GET /beacon/latest HTTP/1.1" 200 -
.127.0.0.1 - - [10/Jun/2024 00:14:27] "GET /beacon/latest HTTP/1.1" 500 -
=== caught exception in promise ===
Traceback (most recent call last):
  File "/nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/promise.py", line 235, in _threaded_do
    our_r = self.func(*args, **self.kwargs)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/http.py", line 93, in _request
    raise ConnectionError("HTTP {}: {} - {}".format(
ConnectionError: HTTP 500: <http.client.HTTPResponse object at 0x7ffff521dc60> - <html><body><p>KO</p></body></html>
promise.func=<function Plugin.update_check.<locals>.on_success at 0x7ffff50ac0e0>
promise.args=(<openpaperwork_core.Core object at 0x7ffff7099510>,)
promise.kwargs={}
promise.parent=ThreadedPromise<<bound method JsonHttp._request of <openpaperwork_core.http.JsonHttp object at 0x7ffff50b0590>>>(140737304530256)
promise.parent_promise_return=None
=== Promise was created by ===
 0:       <frozen runpy>: L  198: _run_module_as_main
 1:       <frozen runpy>: L   88: _run_code
 2: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/__main__.py: L   18: <module>
 3: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/main.py: L  102: __init__
 4: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/main.py: L  274: runTests
 5: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/runner.py: L  217: run
 6: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L   84: __call__
 7: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L  122: run
 8: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L   84: __call__
 9: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L  122: run
10: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L   84: __call__
11: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py: L  122: run
12: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/case.py: L  678: __call__
13: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/case.py: L  623: run
14: /nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/case.py: L  579: _callTestMethod
15: /build/source/paperwork-backend/tests/beacon/tests_update.py: L  104: test_server_down
16: /nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/__init__.py: L  453: call_one
17: /nix/store/bh75lqbhl6xc9g0f6y2g05wcb1gk9k5x-python3.11-openpaperwork-gtk-2.2.2/lib/python3.11/site-packages/openpaperwork_gtk/mainloop/glib.py: L   66: mainloop
18: /nix/store/0x1rkqvaiddldc1si8wjwphz7wbny269-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/overrides/GLib.py: L  497: run
19: /nix/store/bh75lqbhl6xc9g0f6y2g05wcb1gk9k5x-python3.11-openpaperwork-gtk-2.2.2/lib/python3.11/site-packages/openpaperwork_gtk/mainloop/glib.py: L  160: decorator
20: /nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/beacon/__init__.py: L   58: do
21: /nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/beacon/update.py: L   87: update_check
22: /nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/promise.py: L   53: then
23: /nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/promise.py: L   35: __init__
Failed to look for update
Traceback (most recent call last):
  File "/nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/promise.py", line 235, in _threaded_do
    our_r = self.func(*args, **self.kwargs)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/http.py", line 93, in _request
    raise ConnectionError("HTTP {}: {} - {}".format(
ConnectionError: HTTP 500: <http.client.HTTPResponse object at 0x7ffff521dc60> - <html><body><p>KO</p></body></html>
......Failed to convert file:///build/source/paperwork-backend/tests/converter/test.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmpan0yka2j/doc.pdf|file:///build/tmpdjxgrse_.pdf (PDF)
Command was: ['/nix/store/a5y4qdqwmfp5ad796pnr9h45hkpf501j-libreoffice-7.6.7.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmpan0yka2j', '/build/tmpan0yka2j/doc.docx']
LibreOffice stdout: b''
LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
F...Failed to convert file:///build/tmpmer49usm/20240610_0014_45/doc.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmpfpvc7gch/doc.pdf|file:///build/tmpmer49usm/20240610_0014_45/doc.pdf (PDF)
Command was: ['/nix/store/a5y4qdqwmfp5ad796pnr9h45hkpf501j-libreoffice-7.6.7.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmpfpvc7gch', '/build/tmpfpvc7gch/doc.docx']
LibreOffice stdout: b''
LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
.s........./nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/base_events.py:693: ResourceWarning: unclosed event loop <_UnixSelectorEventLoop running=False closed=False debug=False>
  _warn(f"unclosed event loop {self!r}", ResourceWarning, source=self)
ResourceWarning: Enable tracemalloc to get the object allocation traceback
....Data version doesn't match (-1 != 2). Forcing full sync
...No calibration found. Cannot crop page file:///some_work_dir/some_doc_id p2
.../nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/base_events.py:679: RuntimeWarning: coroutine 'Plugin.mainloop_schedule.<locals>.decorator' was never awaited
  self._ready.clear()
RuntimeWarning: Enable tracemalloc to get the object allocation traceback
<frozen importlib._bootstrap_external>:729: ResourceWarning: unclosed file <_io.BufferedReader name='/build/source/paperwork-backend/tests/guesswork/cropping/test_img.jpeg'>
ResourceWarning: Enable tracemalloc to get the object allocation traceback
read() failed: fd=16, r=-1, got=0, expected=4; 9, Bad file descriptor..Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
Failed to extract features
Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/label/sklearn/__init__.py", line 174, in transform
    features = vectorizer.fit_transform(corpus)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 2138, in fit_transform
    X = super().fit_transform(raw_documents)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/base.py", line 1474, in wrapper
    return fit_method(estimator, *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 1373, in fit_transform
    self._validate_vocabulary()
  File "/nix/store/29vig1xp5a0mamssg4sj5xylprwj3j1x-python3.11-scikit-learn-1.4.2/lib/python3.11/site-packages/sklearn/feature_extraction/text.py", line 497, in _validate_vocabulary
    raise ValueError("empty vocabulary passed to fit")
ValueError: empty vocabulary passed to fit
.....Orientation guessing: Failed to guess orientation
Traceback (most recent call last):
  File "/nix/store/qkvibl71x09y776gjx5b5y8lx010dg9b-python3.11-pyocr-0.8.5/lib/python3.11/site-packages/pyocr/tesseract.py", line 229, in detect_orientation
    angle = int(output.get('Rotate', output['Orientation in degrees']))
                                     ~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
KeyError: 'Orientation in degrees'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/g0cj0sgpb17h91npxkhkpx8sx7a302bw-python3.11-paperwork-backend-2.2.2/lib/python3.11/site-packages/paperwork_backend/guesswork/orientation/pyocr.py", line 189, in guess_page_orientation_by_url
    r = ocr_tool.detect_orientation(img, lang="+".join(ocr_langs))
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qkvibl71x09y776gjx5b5y8lx010dg9b-python3.11-pyocr-0.8.5/lib/python3.11/site-packages/pyocr/tesseract.py", line 238, in detect_orientation
    raise TesseractError(-1, "No script found in image (%s - %s)"
pyocr.error.TesseractError: (-1, "No script found in image ('Orientation in degrees' - Too few characters. Skipping this page\nError during processing.)")
./nix/store/37lxhxayqi9b9jzzc8diy5xmbb6hzwh9-python3.11-openpaperwork-core-2.2.2/lib/python3.11/site-packages/openpaperwork_core/resources/setuptools.py:4: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
.../nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/suite.py:84: ResourceWarning: unclosed file <_io.BufferedReader name='/build/source/paperwork-backend/tests/imgedit/test_img.png'>
  return self.run(*args, **kwds)
ResourceWarning: Enable tracemalloc to get the object allocation traceback
Failed to open index 'file:///build/.local/share/openpaperwork_core/workdir_data/papers_8fGaqF6w/index': Index 'MAIN' does not exist in FileStorage('/build/.local/share/openpaperwork_core/workdir_data/papers_8fGaqF6w/index'). Will rebuild index from scratch
..........All pages of document file:///build/paperwork_tests_all_z1874fm6/19851224_1233_00 have been removed. Removing document
........Failed to convert file:///build/tmpsnmuju6h/some_doc/doc.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmpppdndg0h/doc.pdf|file:///build/tmpsnmuju6h/some_doc/doc.pdf (PDF)
Command was: ['/nix/store/a5y4qdqwmfp5ad796pnr9h45hkpf501j-libreoffice-7.6.7.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmpppdndg0h', '/build/tmpppdndg0h/doc.docx']
LibreOffice stdout: b''
LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
FFailed to convert file:///build/tmpnx0akn5r/some_doc/doc.docx (application/vnd.openxmlformats-officedocument.wordprocessingml.document) to file:///build/tmp0hadhzns/doc.pdf|file:///build/tmpnx0akn5r/some_doc/doc.pdf (PDF)
Command was: ['/nix/store/a5y4qdqwmfp5ad796pnr9h45hkpf501j-libreoffice-7.6.7.2-wrapped/bin/libreoffice', '--nocrashreport', '--nodefault', '--nofirststartwizard', '--nolockcheck', '--nologo', '--norestore', '--headless', '--convert-to', 'pdf', '--outdir', '/build/tmp0hadhzns', '/build/tmp0hadhzns/doc.docx']
LibreOffice stdout: b''
LibreOffice stderr: b'mkdir: cannot create directory \xe2\x80\x98/run/user\xe2\x80\x99: Permission denied\n'
F..file:///some_doc/paper.2.words contains invalid XML (no element found: line 1, column 0). Will try with HTML parser
................................./nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/unittest/case.py:579: ResourceWarning: unclosed file <_io.BufferedReader name='/build/source/paperwork-backend/tests/pillow/test_doc.png'>
  if method() is not None:
ResourceWarning: Enable tracemalloc to get the object allocation traceback
./nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/base_events.py:693: ResourceWarning: unclosed event loop <_UnixSelectorEventLoop running=False closed=False debug=False>
  _warn(f"unclosed event loop {self!r}", ResourceWarning, source=self)
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/python3.11/asyncio/base_events.py:679: RuntimeWarning: coroutine 'Plugin.mainloop_schedule.<locals>.decorator' was never awaited
  self._ready.clear()
RuntimeWarning: Enable tracemalloc to get the object allocation traceback
/build/source/paperwork-backend/tests/poppler/tests_file.py:26: ResourceWarning: unclosed file <_io.BufferedReader name='/build/source/paperwork-backend/tests/guesswork/cropping/test_img.jpeg'>
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
/build/source/paperwork-backend/tests/poppler/tests_file.py:26: ResourceWarning: unclosed file <_io.BufferedReader name='/build/source/paperwork-backend/tests/guesswork/orientation/test_img2.png'>
  gc.collect()
ResourceWarning: Enable tracemalloc to get the object allocation traceback
.......
======================================================================
FAIL: test_convert_pdf (tests.converter.tests_libreoffice.TestLibreOfficePdf.test_convert_pdf)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/paperwork-backend/tests/converter/tests_libreoffice.py", line 33, in test_convert_pdf
    self.assertTrue(self.core.call_success("fs_exists", tmp_url))
AssertionError: None is not true

======================================================================
FAIL: test_on_page_get_img_url (tests.model.tests_converted.TestConvertedPdf.test_on_page_get_img_url)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/paperwork-backend/tests/model/tests_converted.py", line 70, in test_on_page_get_img_url
    self.assertTrue(os.access(pdf, os.R_OK))
AssertionError: False is not true

======================================================================
FAIL: test_sync (tests.model.tests_converted.TestConvertedPdf.test_sync)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/paperwork-backend/tests/model/tests_converted.py", line 90, in test_sync
    self.assertTrue(os.access(pdf, os.R_OK))
AssertionError: False is not true

----------------------------------------------------------------------
Ran 106 tests in 42.690s

FAILED (failures=3, skipped=1)
/nix/store/xfhkjnpqjwlf6hlk1ysmq3aaq80f3bjj-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
