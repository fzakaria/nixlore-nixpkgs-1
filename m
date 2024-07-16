From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lime3ds: 2114 -> 2115
Date: Tue, 16 Jul 2024 11:54:25 +0000
Message-ID: <327370.rc1679258976@nixpkgs.nixlore.dev>
In-Reply-To: <327370.patch.27acd6ca49fd@nixpkgs.nixlore.dev>
References: <327370@nixpkgs.nixlore.dev> <327370.patch.27acd6ca49fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327370#discussion_r1679258976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lime3ds/package.nix b/pkgs/by-name/li/lime3ds/package.nix
> @@ -39,18 +39,20 @@
>  , enableCubeb ? true , cubeb
>  , useDiscordRichPresence ? false , rapidjson
>  }: let
> +  inherit (lib) optional optionals cmakeBool optionalString getLib makeLibraryPath;

IMO maintaining those lists is not an improvement but if you want to.
