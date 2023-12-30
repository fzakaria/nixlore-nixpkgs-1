From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] archivebox: 0.6.2 -> 0.7.2
Date: Sat, 30 Dec 2023 09:57:36 +0000
Message-ID: <277647.rc1438538189@nixpkgs.nixlore.dev>
In-Reply-To: <277647.rc1438511143@nixpkgs.nixlore.dev>
References: <277647@nixpkgs.nixlore.dev> <277647.rc1438511143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277647#discussion_r1438538189
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -34,38 +40,47 @@ let
> [...]
>      };
>    };
>  in
>  
>  python.pkgs.buildPythonApplication rec {
>    pname = "archivebox";
> -  version = "0.6.2";
> +  version = "0.7.1";

To anything specific? The project seems to work as-is.
