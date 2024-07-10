From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Package.ssort: init at 0.13.0
Date: Wed, 10 Jul 2024 19:48:48 +0000
Message-ID: <324722.rc1672853010@nixpkgs.nixlore.dev>
In-Reply-To: <324722.rc1672626656@nixpkgs.nixlore.dev>
References: <324722@nixpkgs.nixlore.dev> <324722.rc1672626656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324722#discussion_r1672853010
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  preCheck = ''
> +    substituteInPlace tests/test_executable.py \
> +      --replace-fail '["ssort"]' "['${placeholder "out"}/bin/ssort']" \
> +      --replace-fail '["ssort",' "['${placeholder "out"}/bin/ssort',"
> +  '';

i had natsukium solution in preCheck if that is not ok, i can still make the changes. Once again thank you for your feedback @superherointj
