From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sun, 19 Jan 2025 07:19:15 +0000
Message-ID: <374176.c2600737296@nixpkgs.nixlore.dev>
In-Reply-To: <374176@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#issuecomment-2600737296
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374176`

### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-tui

### Reviewed points

  :white_check_mark: 25 | :red_circle: 1
- [x] All package paths [fit the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#file-naming-and-organisation) (e.g., `pkgs/by-name/so/some-package/package.nix` for top-level packages).
  - [x] Package name fits guidelines.
  - [x] Package version fits [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [x] The packages sources are fetched using the appropriate functions (e.g., packages from GitHub should use `fetchFromGitHub`).
  - [x] The package sources use `mirror://` URLs when available.
  - [x] `tag` is used instead of `rev` for tag versions.
  - [x] `hash` is used instead of `sha256` for hashes.
  - [x] Build time only dependencies are declared in `nativeBuildInputs` or its equivalent in the used builder.
  - [x] The list of `phases` is not overridden.
  - [x] When a phase (like `installPhase`) is overridden, it starts with `runHook preInstall` and ends with `runHook postInstall`.
  - [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
  - [x] Patches that are remotely available are fetched rather than vendored.
  - [x] Package builds on x86_64-linux.
  - [x] Executables tested on x86_64-linux.
  - [x] `meta.description` is set and fits guidelines.
	- [x] Descriptions should not contain complete sentences and should consist of phrases that fill the blank in " is a/an/the ____" (starting with a capital letter).
  - [x] `meta.license` fits upstream license.
  - [x] `meta.platforms` should be set (or the package will not get binary substitutes).
  - [x] Maintainers in `meta.maintainers` must be set.
    - This can be the package submitter or a community member that accepts taking up maintainership of the package.
  - [ ] The `meta.mainProgram` must be set if a main executable exists.
  - [x] Whatever is needed is brought into scope instead of using top-level pkgs to make it easier to override.
  - [x] General `with lib;` is not used.
  - [x] If possible, update script is provided.
  - [x] If possible, tests are provided.
  - [x] The code contains no typos and all typos have been reported.

### Additional comments
Builds and runs. Not tested beyond interactively creating the configuration (no Jellyfin server set up).
