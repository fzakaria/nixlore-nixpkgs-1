From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 06:02:53 +0000
Message-ID: <310343.rc1597364580@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597364580
X-GitHub-Login: emilytrau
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

I'm afraid I don't have the time anymore to commit to maintaining ghidra and frankly I don't use it often enough. If you'd be interested in taking lead on maintaining the plugin ecosystem I would be happy to at least help with merges as required.
