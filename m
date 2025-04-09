From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rockcraft: 1.9.0 -> 1.10.0
Date: Wed, 09 Apr 2025 11:55:05 +0000
Message-ID: <397326.rc2035208038@nixpkgs.nixlore.dev>
In-Reply-To: <397326.rc2035167839@nixpkgs.nixlore.dev>
References: <397326@nixpkgs.nixlore.dev> <397326.rc2035167839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397326#discussion_r2035208038
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-cli/default.nix b/pkgs/development/python-modules/craft-cli/default.nix
> @@ -48,6 +48,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  preCheck = ''
> +    mkdir -p check-phase

Done in https://github.com/NixOS/nixpkgs/pull/397326/commits/b64bbcf19dfc66a9c245626db0fa1d3982cd9aba 👍🏻
