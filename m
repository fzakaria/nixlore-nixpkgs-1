From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: fix strictDeps
Date: Mon, 24 Feb 2025 07:20:43 +0000
Message-ID: <384443.rc1967128296@nixpkgs.nixlore.dev>
In-Reply-To: <384443.patch.cf5c72e745a7@nixpkgs.nixlore.dev>
References: <384443@nixpkgs.nixlore.dev> <384443.patch.cf5c72e745a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384443#discussion_r1967128296
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-language-server/package.nix b/pkgs/by-name/ya/yaml-language-server/package.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>      yarn
>      nodejs
>    ];
> +
> +  buildInputs = [ nodejs ];

Maybe add a comment explaining why it shouldn't be removed?
