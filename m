From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlcpp: init 0.1.0-unstable-2024-02-04
Date: Tue, 12 Nov 2024 12:22:19 +0000
Message-ID: <348562.rc1838010385@nixpkgs.nixlore.dev>
In-Reply-To: <348562.rc1837997138@nixpkgs.nixlore.dev>
References: <348562@nixpkgs.nixlore.dev> <348562.rc1837997138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348562#discussion_r1838010385
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvlcpp/package.nix b/pkgs/by-name/li/libvlcpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "videolan";
> +    repo = "libvlcpp";
> +    domain = "code.videolan.org";
> +    rev = "44c1f48e56a66c3f418175af1e1ef3fd1ab1b118";
> +    sha256 = "sha256-nnS4DMz/2VciCrhOBGRb1+kDbxj+ZOnEtQmzs/TJ870=";
> +  };
> +
> +  propagatedBuildInputs = [

i would say yes without it it's relatively useless
