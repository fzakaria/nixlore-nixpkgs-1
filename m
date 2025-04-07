From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Mon, 07 Apr 2025 08:50:06 +0000
Message-ID: <383451.rc2030762063@nixpkgs.nixlore.dev>
In-Reply-To: <383451.rc2019429303@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.rc2019429303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2030762063
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    lzip
> +    patch
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    bubblewrap
> +  ];
> +

I fixed and skipped the necessary tests. Everything seems to be working now.
