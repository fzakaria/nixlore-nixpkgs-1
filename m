From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.1 -> 4.2.2
Date: Fri, 01 Dec 2023 03:05:41 +0000
Message-ID: <270548.rc1411550473@nixpkgs.nixlore.dev>
In-Reply-To: <270548.rc1409636563@nixpkgs.nixlore.dev>
References: <270548@nixpkgs.nixlore.dev> <270548.rc1409636563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270548#discussion_r1411550473
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
> @@ -9,15 +9,15 @@ let
>    python = python3;
>  in python.pkgs.buildPythonApplication rec {
>    pname = "spotdl";
> -  version = "4.2.1";
> +  version = "4.2.2";
>  
>    format = "pyproject";

cheers :+1:
