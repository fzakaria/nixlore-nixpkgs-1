From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speki: init at 0.1.0
Date: Tue, 17 Jun 2025 08:20:47 +0000
Message-ID: <417442.rc2151638579@nixpkgs.nixlore.dev>
In-Reply-To: <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev> <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442#discussion_r2151638579
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  gtk3,
> +  libsoup_3,
> +  webkitgtk_4_1,
> +  xdotool,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "speki";
> +  version = "0.1.0";

Since the commit you are using isn't tagged nor contains Cargo.toml edits, there's a convention to specify the commit's date (see pkgs/README.md)
```suggestion
  version = "0.1.0-unstable-2025-06-17";
```
