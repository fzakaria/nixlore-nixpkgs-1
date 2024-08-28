From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: add README.md
Date: Wed, 28 Aug 2024 12:16:48 +0000
Message-ID: <337917.rc1734570891@nixpkgs.nixlore.dev>
In-Reply-To: <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
References: <337917@nixpkgs.nixlore.dev> <337917.patch.5ce85be993e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337917#discussion_r1734570891
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/README.md b/pkgs/applications/emulators/retroarch/README.md
> @@ -0,0 +1,68 @@
> [...]
> +   - If the core needs submodules, set `fetch_submodules` parameter to `True`
> +   - To pin the core to a specific release, set `rev` parameter
> +2. Run `./pkgs/applications/emulators/retroarch/update_cores.py <emulator>` to
> +   generate [`hashes.json`](./hashes.json) file
> +3. Add your new core to [`cores.nix`](./cores.nix) file, using
> +   [`mkLibretroCore`](./mkLibretroCore.nix) function
> +   - In general, the attribute name should be the same as the repo name, unless
> +   there is a good reason not too

```suggestion
   there is a good reason not to
```
