From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 14:31:19 +0000
Message-ID: <311836.rc1601761006@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1601231572@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1601231572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601761006
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/make-rules/package.nix
> @@ -0,0 +1,28 @@
> +{ mkDerivation, stdenv }:
> +
> +mkDerivation {
> +  path = "share/mk";
> +  noCC = true;
> +
> +  buildInputs = [ ];
> +  nativeBuildInputs = [ ];

Yes because there are default deps to be cancelled.
