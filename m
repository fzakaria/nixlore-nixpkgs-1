From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.anthropic: 0.19.1 -> 0.25.6
Date: Tue, 30 Apr 2024 19:40:52 +0000
Message-ID: <307401.rc1585442170@nixpkgs.nixlore.dev>
In-Reply-To: <307401.patch.6da08f5f1152@nixpkgs.nixlore.dev>
References: <307401@nixpkgs.nixlore.dev> <307401.patch.6da08f5f1152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307401#discussion_r1585442170
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
> @@ -19,7 +22,7 @@
>  
>  buildPythonPackage rec {
>    pname = "anthropic";
> -  version = "0.19.1";
> +  version = "0.25.6";

0.25.7 is out, but that shouldn't block this merge.
