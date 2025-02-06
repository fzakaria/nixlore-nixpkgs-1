From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] bundler: 2.5.22 -> 2.6.2
Date: Thu, 06 Feb 2025 13:16:24 +0000
Message-ID: <377415.rc1944707871@nixpkgs.nixlore.dev>
In-Reply-To: <377415.patch.77e4ac8216d9@nixpkgs.nixlore.dev>
References: <377415@nixpkgs.nixlore.dev> <377415.patch.77e4ac8216d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377415#discussion_r1944707871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
> @@ -2,46 +2,38 @@
> [...]
> -  version = "2.5.22";
> -  source.sha256 = "sha256-dj8w1ZjuWHQu6ikoWHVDXqciIY1N8UneNbzjfALOlo4=";
> +  version = "2.6.2";
> +  source.sha256 = "sha256-S4l1bhsFOQ/2eEkRGaEPCXOiBFzJ/LInsCqTlrKPfXQ=";
>    dontPatchShebangs = true;
>  
>    postFixup = ''
>      sed -i -e "s/activate_bin_path/bin_path/g" $out/bin/bundle

This should use substituteInPlace --replace-fail
