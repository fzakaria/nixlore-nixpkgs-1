From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sv2v: fix build and enable
Date: Thu, 15 May 2025 23:15:26 +0000
Message-ID: <407367.rc2092086756@nixpkgs.nixlore.dev>
In-Reply-To: <407367.patch.0471d7da6d48@nixpkgs.nixlore.dev>
References: <407367@nixpkgs.nixlore.dev> <407367.patch.0471d7da6d48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407367#discussion_r2092086756
X-GitHub-Login: sternenseemann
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

Can you open an issue upstream about this and link it in this comment for reference?
