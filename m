From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sat, 11 Oct 2025 09:13:53 +0000
Message-ID: <377643.rc2422645556@nixpkgs.nixlore.dev>
In-Reply-To: <377643.rc2422621576@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev> <377643.rc2422621576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#discussion_r2422645556
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14218,12 +14218,6 @@ with pkgs;
>  
>    linphone = libsForQt5.callPackage ../applications/networking/instant-messengers/linphone { };
>  
> -  lmms = libsForQt5.callPackage ../applications/audio/lmms {

under `pkgs/by-name/lm/lmms` is the derivation. it automatically gets a package named `lmms` that way.
