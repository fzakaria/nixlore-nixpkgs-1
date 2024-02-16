From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos-lsp: init at 0.1.12
Date: Fri, 16 Feb 2024 03:36:21 +0000
Message-ID: <289022.rc1491920827@nixpkgs.nixlore.dev>
In-Reply-To: <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
References: <289022@nixpkgs.nixlore.dev> <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289022#discussion_r1491920827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +,

Please remove that extra comma
