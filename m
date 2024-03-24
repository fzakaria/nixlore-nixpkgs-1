From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 24 Mar 2024 13:13:17 +0000
Message-ID: <296581.rc1536813376@nixpkgs.nixlore.dev>
In-Reply-To: <296581.patch.ce6fa56523dc@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.patch.ce6fa56523dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1536813376
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -59,6 +59,7 @@
>  , postLinkSignHook ? null, signingUtils ? null
>  }:
>  
> +#assert propagateDoc -> bintools ? man;

intentional?
