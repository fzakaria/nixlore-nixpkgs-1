From: "coillteoir" <coillteoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gdtoolkit: 3.3.1 -> 4.2.2
Date: Fri, 03 May 2024 19:20:58 +0000
Message-ID: <308817.rc1589643935@nixpkgs.nixlore.dev>
In-Reply-To: <308817.rc1589623624@nixpkgs.nixlore.dev>
References: <308817@nixpkgs.nixlore.dev> <308817.rc1589623624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308817#discussion_r1589643935
X-GitHub-Login: coillteoir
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

I added the fake sha, and when I try to build, I get the error: `error: gdtoolkit major version 4 does not match godot-server major version 3!`

The only mention of `godot-server` is an alias which will throw an error. Unsure how to move from here.
