From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 26 Nov 2024 07:18:58 +0000
Message-ID: <356705.rc1857937914@nixpkgs.nixlore.dev>
In-Reply-To: <356705.rc1855317073@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.rc1855317073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1857937914
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = name;
> +    rev = "v${version}";
> +    hash = "sha256-otAws63xa6if9uKtMPM5HLTbp5TMLEqf76nVHqxbq6o=";
> +    fetchSubmodules = true;
> +  };
> +
> +  build-system = [
> +    cython

Fixed.
