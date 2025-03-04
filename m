From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: v0.74.1 -> v0.75.1
Date: Tue, 04 Mar 2025 12:19:34 +0000
Message-ID: <385795.rc1979317342@nixpkgs.nixlore.dev>
In-Reply-To: <385795.patch.c1a9ccb9d37f@nixpkgs.nixlore.dev>
References: <385795@nixpkgs.nixlore.dev> <385795.patch.c1a9ccb9d37f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385795#discussion_r1979317342
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -11,13 +11,13 @@
>  
>  buildPythonPackage rec {
>    pname = "grep-ast";
> -  version = "0.4.1";
> +  version = "0.6.1";

Just confirming that this upgrade is actually needed. Aider's author changed the API in grep-ast.
