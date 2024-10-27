From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-plus: init at 1.2.4
Date: Sun, 27 Oct 2024 07:42:14 +0000
Message-ID: <351439.rc1818002814@nixpkgs.nixlore.dev>
In-Reply-To: <351439.rc1817983061@nixpkgs.nixlore.dev>
References: <351439@nixpkgs.nixlore.dev> <351439.rc1817983061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351439#discussion_r1818002814
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -0,0 +1,52 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +

I use empty lines to separate logical blocks of inputs.
