From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 09:55:53 +0000
Message-ID: <310343.rc1597412850@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1597364580@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1597364580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597412850
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,79 @@
> [...]
> +, gradle
> +, ghidra
> +}:
> +
> +let
> +  metaCommon = oldMeta:
> +    oldMeta // (with lib; {
> +      maintainers = (oldMeta.maintainers or []) ++ (with maintainers; [ emilytrau ]);

I'm likely only going to be using Ghidra for ~4 months as I'm writing my thesis, but given the responsibilities described in maintainers/README.md I'm comfortable with maintaining it for a while after that.
Thanks for offering to help with this!
