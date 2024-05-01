From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamsket: remove unneeded symlink
Date: Wed, 01 May 2024 11:49:01 +0000
Message-ID: <307705.rc1586224666@nixpkgs.nixlore.dev>
In-Reply-To: <307705.rc1586057185@nixpkgs.nixlore.dev>
References: <307705@nixpkgs.nixlore.dev> <307705.rc1586057185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307705#discussion_r1586224666
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hamsket/default.nix b/pkgs/applications/networking/instant-messengers/hamsket/default.nix
> @@ -21,7 +21,7 @@ let
>      categories = [ "Network" ];
>    });
>  
> -  appimageContents = appimageTools.extractType2 {
> +  appimageContents = appimageTools.extract {

Hm, I thought you could do it via `src` but perhaps not.
