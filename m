From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 13:06:32 +0000
Message-ID: <372053.rc1907155076@nixpkgs.nixlore.dev>
In-Reply-To: <372053.rc1907058970@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev> <372053.rc1907058970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053#discussion_r1907155076
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -1,23 +1,30 @@
>  {
>    lib,
>    stdenv,
> +  appName,

Is this something you want me to change here ?
