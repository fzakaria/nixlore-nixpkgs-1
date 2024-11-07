From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Thu, 07 Nov 2024 20:03:36 +0000
Message-ID: <353086.rc1833297928@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832646222@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832646222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1833297928
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  buildInputs = [
> +    sqlcipher
> +    openssl
> +  ];
> +

@phaer that was your code, would you mind to edit this? (Push to belamu:353082-bump-signal-export-to-3.2.0 should be possible for you)
