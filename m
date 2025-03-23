From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creek: init at 0.4.2
Date: Sun, 23 Mar 2025 11:22:04 +0000
Message-ID: <392212.rc2009083177@nixpkgs.nixlore.dev>
In-Reply-To: <392212.patch.6df1c4b376a3@nixpkgs.nixlore.dev>
References: <392212@nixpkgs.nixlore.dev> <392212.patch.6df1c4b376a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392212#discussion_r2009083177
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creek/build.zig.zon.nix b/pkgs/by-name/cr/creek/build.zig.zon.nix
> @@ -0,0 +1,111 @@
> [...]
> +  fetchurl,
> +  fetchgit,
> +  runCommandLocal,
> +  zig,
> +  name ? "zig-packages",
> +}:
> +with builtins;
> +with lib;

```suggestion
```
Use inherit or add `lib.` / `builtins.` below.
