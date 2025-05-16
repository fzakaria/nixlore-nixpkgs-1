From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlama: 0.1.30 -> 0.1.36
Date: Fri, 16 May 2025 18:32:17 +0000
Message-ID: <407553.rc2093513573@nixpkgs.nixlore.dev>
In-Reply-To: <407553.rc2093263486@nixpkgs.nixlore.dev>
References: <407553@nixpkgs.nixlore.dev> <407553.rc2093263486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407553#discussion_r2093513573
X-GitHub-Login: liberodark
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

I will see what I can do but it requires ollama to pass all the tests.
