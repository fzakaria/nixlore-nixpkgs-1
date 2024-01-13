From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-protobuf: 3.0.0 -> 2.3.0
Date: Sat, 13 Jan 2024 03:24:49 +0000
Message-ID: <280551.rc1451138990@nixpkgs.nixlore.dev>
In-Reply-To: <280551.patch.18bb8a070536@nixpkgs.nixlore.dev>
References: <280551@nixpkgs.nixlore.dev> <280551.patch.18bb8a070536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280551#discussion_r1451138990
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-protobuf/default.nix b/pkgs/development/python-modules/pure-protobuf/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pure-protobuf";
> -  version = "3.0.0";
> +  version = "2.3.0";

maybe add a comment, what to check next time someone tries to update this
