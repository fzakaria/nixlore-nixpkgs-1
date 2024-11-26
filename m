From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 26 Nov 2024 07:21:54 +0000
Message-ID: <356705.rc1857941535@nixpkgs.nixlore.dev>
In-Reply-To: <356705.rc1855318548@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.rc1855318548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1857941535
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-curated-transformers/default.nix b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  curated-transformers,
> +  spacy,
> +  torch,
> +}:
> +
> +buildPythonPackage rec {
> +  name = "spacy-curated-transformers";
> +  version = "0.3.0";

Fixed.
