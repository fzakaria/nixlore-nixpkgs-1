From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waypipe: add missing runtime dependencies
Date: Sat, 18 Jan 2025 16:46:38 +0000
Message-ID: <374838.rc1921104516@nixpkgs.nixlore.dev>
In-Reply-To: <374838.rc1921104030@nixpkgs.nixlore.dev>
References: <374838@nixpkgs.nixlore.dev> <374838.rc1921104030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374838#discussion_r1921104516
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
> @@ -19,7 +19,7 @@
>  
>  buildPythonPackage rec {
>    pname = "cyclopts";
> -  version = "3.2.0";
> +  version = "3.2.1";

Argh, I was trying to fixup the first commit, I must have accidentally rewritten the previous commit as well.
