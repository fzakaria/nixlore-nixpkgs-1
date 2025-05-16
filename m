From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Fri, 16 May 2025 15:27:01 +0000
Message-ID: <407553.rc2093263486@nixpkgs.nixlore.dev>
In-Reply-To: <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.patch.2844ea446c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2093263486
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlama/package.nix b/pkgs/by-name/rl/rlama/package.nix
> @@ -37,25 +38,29 @@ buildGoModule rec {
>      makeWrapper
>    ];
>  
> +  # Skip tests that require Ollama
> +  doCheck = false;

You are skipping ALL the tests here, can you please adjust the comment or make sure the tests are running?
