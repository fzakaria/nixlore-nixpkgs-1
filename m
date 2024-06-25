From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dssat: init at 4.8.2.12
Date: Tue, 25 Jun 2024 03:12:57 +0000
Message-ID: <315025.rc1651927663@nixpkgs.nixlore.dev>
In-Reply-To: <315025.rc1651921628@nixpkgs.nixlore.dev>
References: <315025@nixpkgs.nixlore.dev> <315025.rc1651921628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315025#discussion_r1651927663
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dssat/package.nix b/pkgs/by-name/ds/dssat/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +, dos2unix
> +, dataRepo ? fetchFromGitHub {
> +    owner = "DSSAT";
> +    repo = "dssat-csm-data";
> +    rev = "v4.8.2.8";
> +    hash = "sha256-hbSBKEvdSd1lfbemfp4Lk4/JcGMXGVjm1x7P7lmmuA0=";
> +  }
> +, ...

Thank you! Fixed.

I was using `nixpkgs-fmt` until now. Good to know. :+1:
