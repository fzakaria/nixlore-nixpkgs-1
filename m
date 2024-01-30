From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix startup issue and upgrade JDK
Date: Tue, 30 Jan 2024 16:33:33 +0000
Message-ID: <284982.rc1471567159@nixpkgs.nixlore.dev>
In-Reply-To: <284982.rc1471335044@nixpkgs.nixlore.dev>
References: <284982@nixpkgs.nixlore.dev> <284982.rc1471335044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284982#discussion_r1471567159
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -3,16 +3,16 @@
>  , fetchurl
>  , makeWrapper
>  , makeDesktopItem
> -# sweethome3d 6.5.2 does not yet fully build&run with jdk 9 and later?
> -, jdk8
> -, jre8
> +, jdk
> +, jre

Fixed
