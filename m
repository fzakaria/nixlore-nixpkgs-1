From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.17.4 -> 0.19.1; migrate to pkgs/by-name
Date: Sun, 16 Feb 2025 20:48:10 +0000
Message-ID: <380841.rc1957411218@nixpkgs.nixlore.dev>
In-Reply-To: <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
References: <380841@nixpkgs.nixlore.dev> <380841.patch.24f4b08c0bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380841#discussion_r1957411218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shards/package.nix b/pkgs/by-name/sh/shards/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +crystal.buildCrystalPackage rec {
> +  pname = "shards";
> +  version = "0.19.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "crystal-lang";
> +    repo = "shards";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
