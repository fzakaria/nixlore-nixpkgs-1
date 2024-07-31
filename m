From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] walksnail-osd-tool: init at 0.3.0
Date: Wed, 31 Jul 2024 12:26:06 +0000
Message-ID: <310812.rc1698422695@nixpkgs.nixlore.dev>
In-Reply-To: <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
References: <310812@nixpkgs.nixlore.dev> <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310812#discussion_r1698422695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walksnail-osd-tool/package.nix b/pkgs/by-name/wa/walksnail-osd-tool/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +, pkg-config
> +, libGL
> +, openssl
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "walksnail-osd-tool";
> +  version = "0.3.0"; # don't forget to update the make-build-reproducible.patch

```suggestion
  version = "0.3.0";
```
we'll notice that when the patch no longer applies 😅
