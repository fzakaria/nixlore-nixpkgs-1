From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frogmouth: update from xdg to xdg-base-dirs
Date: Tue, 24 Oct 2023 23:35:23 +0000
Message-ID: <263241.rc1370943482@nixpkgs.nixlore.dev>
In-Reply-To: <263241.patch.e1e138219ba3@nixpkgs.nixlore.dev>
References: <263241@nixpkgs.nixlore.dev> <263241.patch.e1e138219ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263241#discussion_r1370943482
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
> @@ -15,6 +15,8 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-TMCeIwMEoNDQV9iue4XrdYQMmwofXDvdMMLTZKILQ9Q=";
>    };
>  
> +  patches = [ ./use-xdg-base-dirs.patch ];

Please add a comment as to why this is needed. Also can this patch be upstreamed, or can we fetch the patch from upstream?
