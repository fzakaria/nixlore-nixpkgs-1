From: "fr33zing" <fr33zing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Tue, 12 Dec 2023 04:05:22 +0000
Message-ID: <273555.rc1423377820@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1423264880@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1423264880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1423377820
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32016,21 +32016,13 @@ with pkgs;
> [...]
> -      pyside2-tools
> -      python
> -      pyyaml
> -      scipy
> -      shiboken2;
> -  };
> +  freecad = libsForQt5.callPackage (import ../applications/graphics/freecad {
> +    inherit python3Packages;

done
