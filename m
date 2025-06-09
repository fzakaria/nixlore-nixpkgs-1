From: "Neurofibromin" <Neurofibromin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Mon, 09 Jun 2025 09:35:28 +0000
Message-ID: <414760.rc2135394821@nixpkgs.nixlore.dev>
In-Reply-To: <414760.rc2134108390@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.rc2134108390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2135394821
X-GitHub-Login: Neurofibromin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "0.4.2";
> +  libvlcppSrc = fetchFromGitHub {
> +    owner = "videolan";
> +    repo = "libvlcpp";
> +    rev = "master";
> +    #      sha256 = pkgs.lib.fakeSha256;
> +    sha256 = "sha256-nnS4DMz/2VciCrhOBGRb1+kDbxj+ZOnEtQmzs/TJ870=";
> +  };

Yes, I got it to work with v0.4.3
