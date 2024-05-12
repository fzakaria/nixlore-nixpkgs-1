From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] walksnail-osd-tool: init at 0.3.0
Date: Sun, 12 May 2024 21:23:20 +0000
Message-ID: <310812.rc1597717349@nixpkgs.nixlore.dev>
In-Reply-To: <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
References: <310812@nixpkgs.nixlore.dev> <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310812#discussion_r1597717349
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walksnail-osd-tool/package.nix b/pkgs/by-name/wa/walksnail-osd-tool/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "walksnail-osd-tool";
> +  version = "v0.3.0"; # don't forget to update the make-build-reproducible.patch
> +
> +  src = fetchFromGitHub {
> +    owner = "avsaase";
> +    repo = pname;
> +    rev = "1044026bab773386fe96e20b544f60ad73d24e3f";

```suggestion
    rev = "refs/tags/v${version}";
```
