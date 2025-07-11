From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.53.1 -> 1.54.1
Date: Fri, 11 Jul 2025 15:35:45 +0000
Message-ID: <424342.c3062769716@nixpkgs.nixlore.dev>
In-Reply-To: <424342@nixpkgs.nixlore.dev>
References: <424342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424342#issuecomment-3062769716
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424342`

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/16223318327

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.froide
- python312Packages.froide.dist

  :x: 6 packages failed to build:

- open-webui
- open-webui.dist
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist

  :white_check_mark: 89 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- lacus
- lacus.dist
- pentestgpt
- pentestgpt.dist
- pinnwand
- pinnwand.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.jupyterhub
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-systemdspawner.dist
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterhub-tmpauthenticator.dist
- python312Packages.jupyterhub.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- shot-scraper
- shot-scraper.dist
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist

---

Error logs: `x86_64-linux`

python312Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-fepizguw/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

python313Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-6f7x331f/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python312Packages.froide
- python312Packages.froide.dist

  :x: 4 packages failed to build:

- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist

  :white_check_mark: 89 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- lacus
- lacus.dist
- pentestgpt
- pentestgpt.dist
- pinnwand
- pinnwand.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.jupyterhub
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-systemdspawner.dist
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterhub-tmpauthenticator.dist
- python312Packages.jupyterhub.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- shot-scraper
- shot-scraper.dist
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist

---

Error logs: `aarch64-linux`

python312Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-aarch64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-qmxsncfk/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

python313Packages.jupyterhub-ldapauthenticator
<pre>running install_scripts
creating build/bdist.linux-aarch64/wheel/jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-lcj2f3az/jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/licenses/LICENSE'
adding 'ldapauthenticator/__init__.py'
adding 'ldapauthenticator/ldapauthenticator.py'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/METADATA'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/WHEEL'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/entry_points.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/top_level.txt'
adding 'jupyterhub_ldapauthenticator-2.0.2.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jupyterhub_ldapauthenticator-2.0.2-py3-none-any.whl
  - ldap3>=2.9.1 not satisfied by version 2.9</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 20 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- theharvester
- theharvester.dist

  :white_check_mark: 43 packages built:

- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- lacus
- lacus.dist
- pentestgpt
- pentestgpt.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- shot-scraper
- shot-scraper.dist
- urlwatch
- urlwatch.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 63 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- changedetection-io
- changedetection-io.dist
- lacus
- lacus.dist
- pentestgpt
- pentestgpt.dist
- playwright (playwright-driver)
- playwright-mcp
- playwright-test
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.playwright
- python312Packages.playwright-stealth
- python312Packages.playwright-stealth.dist
- python312Packages.playwright.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.pycookiecheat
- python312Packages.pycookiecheat.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.playwright
- python313Packages.playwright-stealth
- python313Packages.playwright-stealth.dist
- python313Packages.playwright.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.pycookiecheat
- python313Packages.pycookiecheat.dist
- python313Packages.pytest-playwright
- python313Packages.pytest-playwright.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- shot-scraper
- shot-scraper.dist
- theharvester
- theharvester.dist
- urlwatch
- urlwatch.dist
