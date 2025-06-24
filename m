From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 24 Jun 2025 14:48:15 +0000
Message-ID: <418547.rc2164237189@nixpkgs.nixlore.dev>
In-Reply-To: <418547.rc2162909767@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev> <418547.rc2162909767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#discussion_r2164237189
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  meta = {
> +    description = "SMT solver frontend for OCaml";
> +    homepage = "https://formalsec.github.io/smtml/smtml/";
> +    downloadPage = "https://github.com/formalsec/smtml";
> +    changelog = "https://github.com/formalsec/smtml/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    broken = stdenv.hostPlatform.isDarwin;

The log I posted as text (not the link) was a full build log on Darwin. Thanks.
