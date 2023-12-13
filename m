From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: fix darwin build
Date: Wed, 13 Dec 2023 14:49:55 +0000
Message-ID: <273421.rc1425466669@nixpkgs.nixlore.dev>
In-Reply-To: <273421.rc1425423521@nixpkgs.nixlore.dev>
References: <273421@nixpkgs.nixlore.dev> <273421.rc1425423521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273421#discussion_r1425466669
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wamr/default.nix b/pkgs/development/interpreters/wamr/default.nix
> @@ -31,8 +31,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.asl20;
>      mainProgram = "iwasm";
>      maintainers = with maintainers; [ ereslibre ];

Ah okay, `10.rebuild-darwin: 0` means "do not rebuild on darwin". I see. I have seen these labels many times but I did not know the meaning of `:0`, `:1` or `:1-10`, `:11:100`, `:101-500`, etc... I always assumed that a label with `rebuild-darwin` would rebuild on darwin.
