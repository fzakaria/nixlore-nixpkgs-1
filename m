From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdd: 0.2.0 -> 0.4.3
Date: Fri, 04 Jul 2025 05:13:33 +0000
Message-ID: <422148.rc2184432855@nixpkgs.nixlore.dev>
In-Reply-To: <422148.rc2183278896@nixpkgs.nixlore.dev>
References: <422148@nixpkgs.nixlore.dev> <422148.rc2183278896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422148#discussion_r2184432855
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jd/jdd/package.nix b/pkgs/by-name/jd/jdd/package.nix
> @@ -5,36 +5,30 @@
>    versionCheckHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoModule rec {

Sounds great. I've reverted it back.
