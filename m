From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sat, 18 Jan 2025 19:36:06 +0000
Message-ID: <374176.c2599851712@nixpkgs.nixlore.dev>
In-Reply-To: <374176@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#issuecomment-2599851712
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. Thank you for contributing :heart:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374176`

### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-tui

### Reviewed points

  :white_check_mark: 18 | :red_circle: 5
- [x] package path fits guidelines (e.g., `pkgs/by-name/so/some-package/package.nix` for top-level packages).
- [x] Package name fits guidelines.
- [ ] Package version fits [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
- [x] Source is fetched using the appropriate function.
- [ ] `tag` is used instead of `rev` for tag versions.
- [x] `hash` is used instead of `sha256` for hashes.
- [x] Build time only dependencies are declared in `nativeBuildInputs` or its equivalent in the used builder.
- [x] The list of `phases` is not overridden.
- [x] When a phase (like `installPhase`) is overridden, it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
- [x] Patches that are remotely available are fetched rather than vendored.
- [x] Package builds on x86_64-linux.
- [x] Executables tested on x86_64-linux.
- [ ] `meta.description` is set and fits guidelines.
	- [ ] Descriptions should not contain complete sentences and should consist of phrases that fill the blank in " is a/an/the ____" (starting with a capital letter).
- [x] `meta.license` fits upstream license.
- [x] `meta.platforms` is set.
- [x] `meta.maintainers` is set.
- [x] `meta.mainProgram` is set, if applicable.
- [x] Whatever is needed is brought into scope instead of using top-level pkgs to make it easier to override.
- [x] General `with lib;` is not used.
- [ ] If possible, update script is provided.
- [x] If possible, tests are provided.

### Additional comments
Builds and runs, but I do not have a server setup to complete the initial configuration of the application further.
