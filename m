From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frogmouth: update from xdg to xdg-base-dirs
Date: Tue, 24 Oct 2023 23:41:40 +0000
Message-ID: <263241.rc1370948734@nixpkgs.nixlore.dev>
In-Reply-To: <263241.rc1370943482@nixpkgs.nixlore.dev>
References: <263241@nixpkgs.nixlore.dev> <263241.rc1370943482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263241#discussion_r1370948734
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
> @@ -15,6 +15,8 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-TMCeIwMEoNDQV9iue4XrdYQMmwofXDvdMMLTZKILQ9Q=";
>    };
>  
> +  patches = [ ./use-xdg-base-dirs.patch ];

I can fetch the patch from upstream (@figsoda's patch https://github.com/Textualize/frogmouth/pull/59 has rotted; my PR https://github.com/Textualize/frogmouth/pull/85 is still able to be applied.)

It looks like upstream is not disposed to merge it, though, for reasons involving the metadata on `xdg-base-dirs`.
