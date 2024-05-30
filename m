From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Thu, 30 May 2024 20:04:58 +0000
Message-ID: <284161.rc1621369446@nixpkgs.nixlore.dev>
In-Reply-To: <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev> <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#discussion_r1621369446
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
> @@ -8,6 +8,8 @@
>  , after ? null
>  , condition ? null
>  , phase ? "2"
> +, extraArgsStart ? []

Can we name these `prependExtraArgs` and `appendExtraArgs`?
