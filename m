From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 3.7.0 -> 3.7.1
Date: Tue, 19 Mar 2024 21:31:56 +0000
Message-ID: <297119.c2008171283@nixpkgs.nixlore.dev>
In-Reply-To: <297119@nixpkgs.nixlore.dev>
References: <297119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297119#issuecomment-2008171283
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you update passthru with this? It should fix the darwin tests.
> 
> ```diff
> -        nixos = nixosTests.fish;
> +        nixos = lib.optionalAttrs stdenv.isLinux nixosTests.fish;
> ```

Can you please address this please?
