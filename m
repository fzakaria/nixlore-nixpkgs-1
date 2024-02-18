From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Sun, 18 Feb 2024 15:12:08 +0000
Message-ID: <289733.rc1493786153@nixpkgs.nixlore.dev>
In-Reply-To: <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.patch.50f78df6941d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1493786153
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -1,44 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    hatch-vcs
> +    hatchling
> +  ];
>  
>    propagatedBuildInputs = [
>      pyqt5
> +    packaging

Just confirming, is this really required at runtime?
