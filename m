From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop d-xo
Date: Thu, 21 Aug 2025 13:16:27 +0000
Message-ID: <424419.rc2291035801@nixpkgs.nixlore.dev>
In-Reply-To: <424419.patch.ef481bfb2bab@nixpkgs.nixlore.dev>
References: <424419@nixpkgs.nixlore.dev> <424419.patch.ef481bfb2bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424419#discussion_r2291035801
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hs/hsd/package.nix b/pkgs/by-name/hs/hsd/package.nix
> @@ -40,6 +40,5 @@ buildNpmPackage rec {
>      description = "Implementation of the Handshake protocol";
>      homepage = "https://github.com/handshake-org/hsd";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ d-xo ];

shouldn't these be left as empty lists?
