From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simplenote: init at version 2.22.2
Date: Wed, 09 Apr 2025 05:54:38 +0000
Message-ID: <373955.c2788354843@nixpkgs.nixlore.dev>
In-Reply-To: <373955@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955#issuecomment-2788354843
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373955`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplenote

### Reviewed points

  :white_check_mark: Correct: 26 | :grey_question: Not reviewed: 0 | :question: Compromise: 1 | :red_circle: Needs changes: 1
- [x] All package paths [fit the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation) (e.g., `pkgs/by-name/so/some-package/package.nix` for top-level packages).
  - [x] Package name fits guidelines.
  - [x] Package version fits [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [ ] :question: If possible, the package is built from source instead of fetching pre-built binaries.
    - It helps us do things like patch out (security) issues and support more architectures, beside others.
  - [x] The packages sources are fetched using the appropriate functions (e.g., packages from GitHub should use `fetchFromGitHub`).
    - [x] The package sources use `mirror://` URLs when available.
    - [x] `tag` is used instead of `rev` for tag versions if possible.
    - [x] `hash` is used instead of `sha256` for hashes if possible.
  - [x] Build time only dependencies are declared in `nativeBuildInputs` or its equivalent in the used builder.
  - [x] The list of `phases` is not overridden.
  - [x] When a phase (like `installPhase`) is overridden, it starts with `runHook preInstall` and ends with `runHook postInstall`.
  - [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
  - [x] Patches that are remotely available are fetched rather than vendored.
  - [x] Package builds on x86_64-linux.
  - [x] Executables tested on x86_64-linux.
  - [x] All the meta fields [fit the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) and contain the correct information:
    - [x] `meta.description` is set and fits guidelines.
	  - Description should not contain complete sentences and should consist of phrases that fill the blank in "is a/an/the ____" (starting with a capital letter).
    - [x] `meta.license` fits upstream licence.
    - [x] `meta.platforms` should be set (or the package will not get binary substitutes).
    - [x] Maintainers in `meta.maintainers` must be set.
      - This can be the package submitter or a community member that accepts taking up maintainership of the package.
    - [ ] :red_circle: The `meta.mainProgram` must be set if a main executable exists.
  - [x] Whatever is needed is brought into scope instead of using top-level pkgs to make it easier to override.
  - [x] General `with lib;` is not used (it increases eval time).
  - [x] If possible, update script is provided.
  - [x] If possible, tests are provided.
  - [x] The code contains no typos, and all typos have been reported.
  - The commit log is clean.
	- [x] Changing the maintainer's list in a separate commit before other commits.
    - [x] Only one commit `<package-name>: init at <version>` adding the new package.

### Possible improvements

Build from source in the future.

### Comments
