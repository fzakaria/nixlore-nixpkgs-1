From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Wed, 14 May 2025 21:59:44 +0000
Message-ID: <403381.rc2089816462@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2089816462
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "hypercore";
> +  version = "11.6.2";

11.7 has been tagged
