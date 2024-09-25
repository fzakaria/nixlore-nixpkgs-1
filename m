From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: link native-messaging-hosts to correct location
Date: Wed, 25 Sep 2024 22:04:22 +0000
Message-ID: <303562.rc1776043034@nixpkgs.nixlore.dev>
In-Reply-To: <303562.rc1675948375@nixpkgs.nixlore.dev>
References: <303562@nixpkgs.nixlore.dev> <303562.rc1675948375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303562#discussion_r1776043034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -52,6 +52,7 @@ let
>      , extraPoliciesFiles ? []
>      , libName ? browser.libName or "firefox" # Important for tor package or the like
>      , nixExtensions ? null
> +    , hasMozSystemDirPatch ? (lib.hasPrefix "firefox" pname && lib.hasSuffix "-bin" pname)

derp 🤦🏼
