From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix failures with pkgs/top-level/release-attrpaths-superset.nix
Date: Sun, 30 Jun 2024 14:20:27 +0000
Message-ID: <319220.rc1660190573@nixpkgs.nixlore.dev>
In-Reply-To: <319220.rc1659909264@nixpkgs.nixlore.dev>
References: <319220@nixpkgs.nixlore.dev> <319220.rc1659909264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319220#discussion_r1660190573
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -99,6 +99,8 @@ let
>  in
>  
>  {
> +  __attrsFailEvaluation = stdenv.isDarwin;

Added the note.
