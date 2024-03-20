From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: fix build by downgrading jdk
Date: Wed, 20 Mar 2024 14:46:28 +0000
Message-ID: <297291.rc1532218466@nixpkgs.nixlore.dev>
In-Reply-To: <297291.rc1532118792@nixpkgs.nixlore.dev>
References: <297291@nixpkgs.nixlore.dev> <297291.rc1532118792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297291#discussion_r1532218466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -3,7 +3,7 @@
>  , fetchurl
>  , makeWrapper
>  , makeDesktopItem
> -, jdk
> +, jdk19

that would work, too
