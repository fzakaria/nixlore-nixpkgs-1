From: "caseyavila" <caseyavila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sat, 12 Jul 2025 22:02:56 +0000
Message-ID: <424674.rc2202946668@nixpkgs.nixlore.dev>
In-Reply-To: <424674.rc2202915153@nixpkgs.nixlore.dev>
References: <424674@nixpkgs.nixlore.dev> <424674.rc2202915153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424674#discussion_r2202946668
X-GitHub-Login: caseyavila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16340,6 +16340,8 @@ with pkgs;
>  
>    wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
>  
> +  wahjam = libsForQt5.callPackage ../applications/audio/wahjam { };
> +

[This](https://ryantm.github.io/nixpkgs/languages-frameworks/qt/) says:

> It is important to import Qt modules directly, that is: qtbase, qtdeclarative, etc. Do not import Qt package sets such as qt5 because the Qt versions of dependencies may not be coherent, causing build and runtime failures.
