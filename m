From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 3.6.1 -> 3.7.0
Date: Tue, 22 Jul 2025 00:09:25 +0000
Message-ID: <420938.c3100016486@nixpkgs.nixlore.dev>
In-Reply-To: <420938@nixpkgs.nixlore.dev>
References: <420938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420938#issuecomment-3100016486
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandboxing issues in dependent packages. (Plus makehuman, which [is broken](https://hydra.nixos.org/job/nixpkgs/trunk/makehuman.x86_64-linux))

## `nixpkgs-review` result for [#420938](https://github.com/NixOS/nixpkgs/pull/420938)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420938 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16406908981

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- pulsar
- sparkleshare

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 50 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- envision
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-linux`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- pulsar
- sparkleshare

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 49 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- envision
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-linux`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 46 packages failed to build:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- makehuman
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

  :white_check_mark: 1 package built:

- git-lfs

---
### `aarch64-darwin` (sandbox = true)

  :x: 46 packages failed to build:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- makehuman
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

  :white_check_mark: 1 package built:

- git-lfs

## `nixpkgs-review` result for [#420938](https://github.com/NixOS/nixpkgs/pull/420938)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420938 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16430423936

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- pulsar
- sparkleshare

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 50 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- envision
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mlv-app
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-linux`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- pulsar
- sparkleshare

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 49 packages built:

- bundix
- cabal2nix
- chirpstack-concentratord
- crate2nix
- crystal2nix
- dub-to-nix
- envision
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- outline
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-linux`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/build/makehuman-final/makehuman /build/makehuman-final
/build/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/build/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/build/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/build/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 46 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `x86_64-darwin`

makehuman
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cp35c5l1mbq0dgkhvm1vm3sbx7bpfb6i-makehuman-source
unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman /nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final
/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- makehuman

  :white_check_mark: 46 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dub-to-nix
- gcalcli
- gcalcli.dist
- git-lfs
- git-unroll
- github-backup
- github-backup.dist
- haskellPackages.cabal2nix-unstable
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- kcl
- lon
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- nvfetcher
- prefetch-yarn-deps
- python312Packages.nixpkgs-updaters-library
- python312Packages.nixpkgs-updaters-library.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- radarr
- sonarr
- sus-compiler
- typescript-language-server
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- yarn2nix

---

Error logs: `aarch64-darwin`

makehuman
<pre>unpacking source archive /nix/store/6jsac8yxp5i1z0m9qafr9cczfkfvl7kd-makehuman-assets-source
source root is .
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman /nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final
/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/lib/getpath.py:152: SyntaxWarning: invalid escape sequence '\D'
  value, type_ = "%USERPROFILE%\Documents", winreg.REG_EXPAND_SZ
Traceback (most recent call last):
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/./compile_targets.py", line 74, in <module>
    np.save(lpath, makehuman.getAssetLicense().toNumpyString())
                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/makehuman.py", line 408, in toNumpyString
    return _packStringDict(self.asDict())
  File "/nix/build/nix-build-makehuman-1.3.0.drv-0/makehuman-final/makehuman/makehuman.py", line 404, in _packStringDict
    text = np.fromstring(text, dtype='S1')
ValueError: The binary mode of fromstring is removed, use frombuffer instead</pre>
