From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grmon: init at 0.1
Date: Mon, 25 Dec 2023 10:54:12 +0000
Message-ID: <273494.rc1436058055@nixpkgs.nixlore.dev>
In-Reply-To: <273494.rc1435867040@nixpkgs.nixlore.dev>
References: <273494@nixpkgs.nixlore.dev> <273494.rc1435867040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273494#discussion_r1436058055
X-GitHub-Login: katexochen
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

Removed all the ldflags and opened https://github.com/NixOS/nixpkgs/pull/276685
