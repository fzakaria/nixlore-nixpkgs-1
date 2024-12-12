From: "evris99" <evris99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] appflowy: 0.7.1 -> 0.8.6
Date: Thu, 12 Dec 2024 23:04:13 +0000
Message-ID: <351509.rc1883006724@nixpkgs.nixlore.dev>
In-Reply-To: <351509.patch.83376d1256d3@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev> <351509.patch.83376d1256d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509#discussion_r1883006724
X-GitHub-Login: evris99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
> @@ -30,7 +30,7 @@ let
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "appflowy";
> -  version = "0.7.1";
> +  version = "0.7.4";

Update to latest version
```suggestion
  version = "0.7.7";
```
