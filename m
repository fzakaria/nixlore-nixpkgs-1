From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] vesktop: update tsx dependency to ^4.6.1
Date: Sun, 17 Mar 2024 22:35:34 +0000
Message-ID: <295540.rc1527629954@nixpkgs.nixlore.dev>
In-Reply-To: <295540.rc1522775834@nixpkgs.nixlore.dev>
References: <295540@nixpkgs.nixlore.dev> <295540.rc1522775834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295540#discussion_r1527629954
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "Vencord";
>      repo = "Vesktop";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-Ot2O5J1wUZAWgdpJNaEUSwtbcNqDdGhzuCtx8Qg+4gg=";
> +    hash = "sha256-wGOyDGY0FpAVS5+MTiKrOpDyd13ng0RLGAENW5tXuR4=";
>    };

Alright, I'm just gonna assume that commit is indeed 0.4.4 and try to recalculate the hash and see if it fits

It did yield the right hash! Great — now I'm gonna redo the patch based on this revision and try again
