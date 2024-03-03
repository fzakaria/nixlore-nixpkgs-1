From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iomelt: fix broken urls, reformat
Date: Sun, 03 Mar 2024 19:03:37 +0000
Message-ID: <289786.rc1510353993@nixpkgs.nixlore.dev>
In-Reply-To: <289786.rc1504945574@nixpkgs.nixlore.dev>
References: <289786@nixpkgs.nixlore.dev> <289786.rc1504945574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289786#discussion_r1510353993
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iomelt/default.nix b/pkgs/os-specific/linux/iomelt/default.nix
> @@ -17,11 +21,13 @@ in stdenv.mkDerivation {
>        --replace /usr $out
>    '';
>  
> +  nativeBuildInputs = [ makeBinaryWrapper ];

you were right, i must missed something, thanks for pointint it out
