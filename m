From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Fri, 22 Mar 2024 19:36:09 +0000
Message-ID: <288072.rc1536102172@nixpkgs.nixlore.dev>
In-Reply-To: <288072.rc1535170831@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.rc1535170831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1536102172
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -6,16 +6,17 @@
>  , enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch
>  , enableVncRenderer ? false
>  , unfreeEnableDiscord ? false
> +, unfreeEnableRoms ? false
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Done
