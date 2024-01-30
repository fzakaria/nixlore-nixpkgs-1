From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweethome3d: fix startup issue and upgrade JDK
Date: Tue, 30 Jan 2024 14:33:29 +0000
Message-ID: <284982.rc1471335044@nixpkgs.nixlore.dev>
In-Reply-To: <284982.patch.ba45aa9f6edf@nixpkgs.nixlore.dev>
References: <284982@nixpkgs.nixlore.dev> <284982.patch.ba45aa9f6edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284982#discussion_r1471335044
X-GitHub-Login: Tungsten842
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

Jre and jdk are the same thing:
https://github.com/NixOS/nixpkgs/blob/1a4d722e81aa9156a3028f6b3846d2156b3a4f76/pkgs/top-level/all-packages.nix#L16441-L16448
