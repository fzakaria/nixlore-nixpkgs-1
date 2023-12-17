From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 5.1.1 -> 5.1.2
Date: Sun, 17 Dec 2023 10:43:51 +0000
Message-ID: <273640.rc1429120616@nixpkgs.nixlore.dev>
In-Reply-To: <273640.rc1428564849@nixpkgs.nixlore.dev>
References: <273640@nixpkgs.nixlore.dev> <273640.rc1428564849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273640#discussion_r1429120616
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -10,11 +10,11 @@ let
>    };
>  in stdenv.mkDerivation (finalAttrs: {
>    pname = "filebot";
> -  version = "5.1.1";
> +  version = "5.1.2";
>  
>    src = fetchurl {
>      url = "https://web.archive.org/web/20230917142929/https://get.filebot.net/filebot/FileBot_${finalAttrs.version}/FileBot_${finalAttrs.version}-portable.tar.xz";

Sorry I missed this comment. I'm wondering why this is working. Does web.archive.org redirect to the real location?
