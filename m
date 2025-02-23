From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add new tool find_dc to nixpkgs
Date: Sun, 23 Feb 2025 21:36:11 +0000
Message-ID: <384374.rc1966895638@nixpkgs.nixlore.dev>
In-Reply-To: <384374.patch.23451281dcf2@nixpkgs.nixlore.dev>
References: <384374@nixpkgs.nixlore.dev> <384374.patch.23451281dcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384374#discussion_r1966895638
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/find_dc/package.nix b/pkgs/by-name/fi/find_dc/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = pkgs.fetchFromGitHub {
> +    owner = "0xthefr34k";
> +    repo = "find_dc";
> +    rev = "v${version}";
> +    hash = "sha256-rPw0H2jlCyeAKGLCR1Gvisv+hHCCmyRWi1k+i5zzxTg=";
> +  };
> +
> +  vendorHash = null;

Is it `null` here?
