From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gdtoolkit: 3.3.1 -> 4.2.2
Date: Fri, 03 May 2024 21:02:57 +0000
Message-ID: <308817.rc1589722734@nixpkgs.nixlore.dev>
In-Reply-To: <308817.rc1589623624@nixpkgs.nixlore.dev>
References: <308817@nixpkgs.nixlore.dev> <308817.rc1589623624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308817#discussion_r1589722734
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -24,7 +24,7 @@ let
>  in
>  python.pkgs.buildPythonApplication rec {
>    pname = "gdtoolkit";
> -  version = "3.3.1";
> +  version = "4.2.2";

This is caused by the assertion on line 65. I think it refers to `godot3-server` at the top. I did a quick serach and there seems to be no `godot4-server`. You might need to find out what exactly replaces `godot3-server`in version 4, and see if this is packaged alrady.
