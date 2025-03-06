From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: switch to openexr_3
Date: Thu, 06 Mar 2025 02:11:33 +0000
Message-ID: <375774.rc1982513000@nixpkgs.nixlore.dev>
In-Reply-To: <375774.patch.c312f6f8187e@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev> <375774.patch.c312f6f8187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774#discussion_r1982513000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -308,7 +307,7 @@ effectiveStdenv.mkDerivation {
>      glib
>      glog
>      pcre2
> -    protobuf_29
> +    protobuf_21

I am on mobile right now so I can't check but was that downgrade here from the beginning? I would rather like up update if am honest 😅😅😅
