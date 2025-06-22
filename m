From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] river-ultitile: init at 1.3.0
Date: Sun, 22 Jun 2025 20:19:32 +0000
Message-ID: <419073.rc2160476512@nixpkgs.nixlore.dev>
In-Reply-To: <419073.rc2160452920@nixpkgs.nixlore.dev>
References: <419073@nixpkgs.nixlore.dev> <419073.rc2160452920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419073#discussion_r2160476512
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river-ultitile/package.nix b/pkgs/by-name/ri/river-ultitile/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  zig_0_14,
> +}:
> +
> +let
> +  programName = "river-ultitle";

sorry for the typo, refactored the occurrences of project name and ensured that there's no typo.

Tested with:

```sh
$ nix repl
Nix 2.28.3
Type :? for help.
nix-repl> :l .
Added 25020 variables.
nix-repl> lib.getExe pkgs.river-ultitile
"/nix/store/1nf0lkph08yp50b1lc7l6yhmr0bywhi5-river-ultitile-1.3.0/bin/river-ultitile"

$ /nix/store/1nf0lkph08yp50b1lc7l6yhmr0bywhi5-river-ultitile-1.3.0/bin/river-ultitile --version
1.3.0
```
