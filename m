From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.vosk: init at 0.3.45
Date: Thu, 20 Jun 2024 00:16:33 +0000
Message-ID: <303328.rc1646773164@nixpkgs.nixlore.dev>
In-Reply-To: <303328.patch.2ee8e973db8d@nixpkgs.nixlore.dev>
References: <303328@nixpkgs.nixlore.dev> <303328.patch.2ee8e973db8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303328#discussion_r1646773164
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vosk/default.nix b/pkgs/development/python-modules/vosk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    srt
> +    requests
> +    tqdm
> +    websockets
> +  ];
> +
> +  meta = with lib; {

`meta.maintainers` must be set, you can add yourself to maintainer list: 
https://github.com/NixOS/nixpkgs/blob/9ac814f96ac41463c3d0507bc0d8c54d43564303/maintainers/README.md
