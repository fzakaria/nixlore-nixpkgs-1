From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] napari: 0.4.18 -> 0.4.19
Date: Sun, 18 Feb 2024 15:31:43 +0000
Message-ID: <289733.rc1493790144@nixpkgs.nixlore.dev>
In-Reply-To: <289733.rc1493786153@nixpkgs.nixlore.dev>
References: <289733@nixpkgs.nixlore.dev> <289733.rc1493786153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289733#discussion_r1493790144
X-GitHub-Login: ocfox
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

This should be my mistake. I will check it.
