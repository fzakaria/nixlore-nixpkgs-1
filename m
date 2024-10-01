From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Tue, 01 Oct 2024 19:16:46 +0000
Message-ID: <344608.rc1783367223@nixpkgs.nixlore.dev>
In-Reply-To: <344608.rc1783230997@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev> <344608.rc1783230997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#discussion_r1783367223
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -38,39 +83,36 @@ stdenv.mkDerivation rec {
>    };
>  
>    # grab the plugin sdk for the desktop icon
> -  pluginsdk = fetchurl {
> -    url = "http://dl.4players.de/ts/client/pluginsdk/pluginsdk_3.1.1.1.zip";
> -    sha256 = "1bywmdj54glzd0kffvr27r84n4dsd0pskkbmh59mllbxvj0qwy7f";
> +  pluginsdk = fetchzip {

None. I always prefer the most specific fetcher too.
