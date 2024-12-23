From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Mon, 23 Dec 2024 20:44:40 +0000
Message-ID: <367485.rc1896109970@nixpkgs.nixlore.dev>
In-Reply-To: <367485.rc1896002190@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.rc1896002190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r1896109970
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soarca/package.nix b/pkgs/by-name/so/soarca/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  go-swag,
> +  nixosTests,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {
> +  pname = "soarca";
> +  version = "1.1.0-beta-1-unstable-2024-12-19";

Got it
