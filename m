From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grmon: init at 0.1
Date: Sun, 24 Dec 2023 18:43:26 +0000
Message-ID: <273494.rc1435867040@nixpkgs.nixlore.dev>
In-Reply-To: <273494.patch.27add5ac6fff@nixpkgs.nixlore.dev>
References: <273494@nixpkgs.nixlore.dev> <273494.patch.27add5ac6fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273494#discussion_r1435867040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grmon/package.nix b/pkgs/by-name/gr/grmon/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  vendorHash = "sha256-ySgWEGHlEJpfB/BZuRs1bELBspEaiaX/UnJai2V/hx0=";
> +
> +  CGO_ENABLED = "0";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-buildid="

Shouldn't setting buildid be part of buildGoModule?
