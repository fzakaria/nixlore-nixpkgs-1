From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Thu, 09 May 2024 13:43:52 +0000
Message-ID: <305586.rc1595472948@nixpkgs.nixlore.dev>
In-Reply-To: <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev> <305586.patch.0a3301fd910c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#discussion_r1595472948
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/private-gpt/default.nix b/pkgs/development/python-modules/private-gpt/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  patches = [
> +    # Fix a vulnerability, to be removed in the next bump version
> +    # See https://github.com/zylon-ai/private-gpt/pull/1890
> +    (fetchpatch {
> +      url = "https://github.com/zylon-ai/private-gpt/commit/86368c61760c9cee5d977131d23ad2a3e063cbe9.patch";
> +      hash = "sha256-4ysRUuNaHW4bmNzg4fn++89b430LP6AzYDoX2HplVH0=";
> +    })
> +  ];

Requested at https://github.com/zylon-ai/private-gpt/pull/1890#issuecomment-2102690392
