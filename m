From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.113.0 -> 1.115.0
Date: Mon, 07 Apr 2025 17:38:49 +0000
Message-ID: <396856.rc2031707078@nixpkgs.nixlore.dev>
In-Reply-To: <396856.rc2031645573@nixpkgs.nixlore.dev>
References: <396856@nixpkgs.nixlore.dev> <396856.rc2031645573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396856#discussion_r2031707078
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo124Module,

yes it is, misremembered and corrected it
