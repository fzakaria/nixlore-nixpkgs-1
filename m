From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: unstable-2019-05-07 -> 0-unstable-2025-01-05, unbreak
Date: Tue, 08 Apr 2025 01:09:43 +0000
Message-ID: <396882.rc2032224322@nixpkgs.nixlore.dev>
In-Reply-To: <396882.rc2032213298@nixpkgs.nixlore.dev>
References: <396882@nixpkgs.nixlore.dev> <396882.rc2032213298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396882#discussion_r2032224322
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifelines/package.nix b/pkgs/by-name/li/lifelines/package.nix
> @@ -13,25 +12,15 @@
>  
>  stdenv.mkDerivation {
>    pname = "lifelines";
> -  version = "unstable-2019-05-07";
> +  version = "unstable-2025-01-05";

Ah good catch, I missed that !
