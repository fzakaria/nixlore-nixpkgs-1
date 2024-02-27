From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iomelt: fix broken urls, reformat
Date: Tue, 27 Feb 2024 20:33:56 +0000
Message-ID: <289786.rc1504945574@nixpkgs.nixlore.dev>
In-Reply-To: <289786.patch.7a651af1367f@nixpkgs.nixlore.dev>
References: <289786@nixpkgs.nixlore.dev> <289786.patch.7a651af1367f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289786#discussion_r1504945574
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iomelt/default.nix b/pkgs/os-specific/linux/iomelt/default.nix
> @@ -17,11 +21,13 @@ in stdenv.mkDerivation {
>        --replace /usr $out
>    '';
>  
> +  nativeBuildInputs = [ makeBinaryWrapper ];

this looks unused
