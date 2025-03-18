From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.click-option-group: cleanup & skip failing test
Date: Tue, 18 Mar 2025 16:15:41 +0000
Message-ID: <391003.c2733864152@nixpkgs.nixlore.dev>
In-Reply-To: <391003@nixpkgs.nixlore.dev>
References: <391003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391003#issuecomment-2733864152
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391003`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 4 packages failed to build:

- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist

  :white_check_mark: 35 packages built:

- checkov
- checkov.dist
- makejinja
- makejinja.dist
- mpvScripts.autosub
- python312Packages.click-option-group
- python312Packages.click-option-group.dist
- python312Packages.cloudsplaining
- python312Packages.cloudsplaining.dist
- semgrep (python312Packages.semgrep)
- semgrep.dist (python312Packages.semgrep.dist)
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.typed-settings
- python312Packages.typed-settings.dist
- whispers (python312Packages.whispers)
- whispers.dist (python312Packages.whispers.dist)
- python313Packages.click-option-group
- python313Packages.click-option-group.dist
- python313Packages.cloudsplaining
- python313Packages.cloudsplaining.dist
- python313Packages.semgrep
- python313Packages.semgrep.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.typed-settings
- python313Packages.typed-settings.dist
- python313Packages.whispers
- python313Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- synadm
- synadm.dist

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :white_check_mark: 35 packages built:

- checkov
- checkov.dist
- makejinja
- makejinja.dist
- mpvScripts.autosub
- python312Packages.click-option-group
- python312Packages.click-option-group.dist
- python312Packages.cloudsplaining
- python312Packages.cloudsplaining.dist
- semgrep (python312Packages.semgrep)
- semgrep.dist (python312Packages.semgrep.dist)
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.typed-settings
- python312Packages.typed-settings.dist
- whispers (python312Packages.whispers)
- whispers.dist (python312Packages.whispers.dist)
- python313Packages.click-option-group
- python313Packages.click-option-group.dist
- python313Packages.cloudsplaining
- python313Packages.cloudsplaining.dist
- python313Packages.semgrep
- python313Packages.semgrep.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.typed-settings
- python313Packages.typed-settings.dist
- python313Packages.whispers
- python313Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- synadm
- synadm.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :white_check_mark: 35 packages built:

- checkov
- checkov.dist
- makejinja
- makejinja.dist
- mpvScripts.autosub
- python312Packages.click-option-group
- python312Packages.click-option-group.dist
- python312Packages.cloudsplaining
- python312Packages.cloudsplaining.dist
- semgrep (python312Packages.semgrep)
- semgrep.dist (python312Packages.semgrep.dist)
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.typed-settings
- python312Packages.typed-settings.dist
- whispers (python312Packages.whispers)
- whispers.dist (python312Packages.whispers.dist)
- python313Packages.click-option-group
- python313Packages.click-option-group.dist
- python313Packages.cloudsplaining
- python313Packages.cloudsplaining.dist
- python313Packages.semgrep
- python313Packages.semgrep.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.typed-settings
- python313Packages.typed-settings.dist
- python313Packages.whispers
- python313Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- synadm
- synadm.dist

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.bentoml
- python312Packages.bentoml.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :x: 4 packages failed to build:

- python312Packages.spsdk
- python312Packages.spsdk.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist

  :white_check_mark: 35 packages built:

- checkov
- checkov.dist
- makejinja
- makejinja.dist
- mpvScripts.autosub
- python312Packages.click-option-group
- python312Packages.click-option-group.dist
- python312Packages.cloudsplaining
- python312Packages.cloudsplaining.dist
- semgrep (python312Packages.semgrep)
- semgrep.dist (python312Packages.semgrep.dist)
- python312Packages.subliminal
- python312Packages.subliminal.dist
- python312Packages.typed-settings
- python312Packages.typed-settings.dist
- whispers (python312Packages.whispers)
- whispers.dist (python312Packages.whispers.dist)
- python313Packages.click-option-group
- python313Packages.click-option-group.dist
- python313Packages.cloudsplaining
- python313Packages.cloudsplaining.dist
- python313Packages.semgrep
- python313Packages.semgrep.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.typed-settings
- python313Packages.typed-settings.dist
- python313Packages.whispers
- python313Packages.whispers.dist
- route-detect
- route-detect.dist
- swaggerhole
- swaggerhole.dist
- synadm
- synadm.dist
