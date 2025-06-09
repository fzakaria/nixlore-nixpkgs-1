From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 09 Jun 2025 18:43:07 +0000
Message-ID: <415184.rc2136265726@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2135956588@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2135956588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2136265726
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -20,14 +23,24 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools-scm ];
>  
> -  dependencies = [ tkinter ];
> +  dependencies = [
> +    tkinter
> +    pyopengl
> +    libGL

Moved to `buildInputs`.
