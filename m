From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sv2v: fix build and enable
Date: Fri, 16 May 2025 02:48:56 +0000
Message-ID: <407367.rc2092233351@nixpkgs.nixlore.dev>
In-Reply-To: <407367.rc2092086756@nixpkgs.nixlore.dev>
References: <407367@nixpkgs.nixlore.dev> <407367.rc2092086756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407367#discussion_r2092233351
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3235,6 +3235,9 @@ self: super:
> 
>    # 2025-04-19: Tests randomly fail 5 out of 10 times
>    fft = dontCheck super.fft;
> +
> +  # 2025-5-15: Too strict bounds on base <4.19

Opened: https://github.com/zachjs/sv2v/issues/317
