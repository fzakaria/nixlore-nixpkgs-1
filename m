From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock-minimal: init at unstable-2023-08-20
Date: Mon, 11 Dec 2023 18:16:38 +0000
Message-ID: <273387.rc1422925466@nixpkgs.nixlore.dev>
In-Reply-To: <273387.rc1422310722@nixpkgs.nixlore.dev>
References: <273387@nixpkgs.nixlore.dev> <273387.rc1422310722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273387#discussion_r1422925466
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -2,7 +2,6 @@
>  , stdenvNoCC }:
>  
>  let
> -  inherit (lib) hasPrefix hasSuffix removeSuffix;

Okay, removed.
