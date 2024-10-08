From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fcitx5-mozc: 2.26.4220.102 -> 2.30.5544.102
Date: Tue, 08 Oct 2024 15:09:57 +0000
Message-ID: <346680.rc1792065519@nixpkgs.nixlore.dev>
In-Reply-To: <346680.rc1789429431@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev> <346680.rc1789429431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680#discussion_r1792065519
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -1,129 +1,145 @@
> [...]
> -    sha256 = "R+w0slVFpqtt7PIr1pyupJjRoQsABVZiMdZ9fKGKAqw=";
> +    fetchSubmodules = true;
> +    rev = "57e67f2a25e4c0861e0e422da0c7d4c232d89fcc";
> +    hash = "sha256-1EZjEbMl+LRipH5gEgFpaKP8uEKPfupHmiiTNJc/T1k=";
>    };
>  
> -  nativeBuildInputs = [ gyp ninja python pkg-config qt5.wrapQtAppsHook six which unzip ];
> +  sourceRoot = "source/src";

I don't know the exact details, but this was a conversation I had when I asked a maintainer.
https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1421921544
