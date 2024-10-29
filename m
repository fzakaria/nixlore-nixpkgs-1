From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: un-decimate
Date: Tue, 29 Oct 2024 10:20:17 +0000
Message-ID: <352004.rc1820522676@nixpkgs.nixlore.dev>
In-Reply-To: <352004.patch.5fe6178b3dbd@nixpkgs.nixlore.dev>
References: <352004@nixpkgs.nixlore.dev> <352004.patch.5fe6178b3dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352004#discussion_r1820522676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
> @@ -45,23 +45,157 @@ let
>        '')
>      ] ++ extraPkgs pkgs;
>  
> -    # https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md#shared-libraries
>      multiPkgs = pkgs: with pkgs; [

Shouldn't we move all of the re-added packages under withGameSpecificLibraries?
