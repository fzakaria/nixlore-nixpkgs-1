From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Tue, 24 Jun 2025 03:57:09 +0000
Message-ID: <418547.rc2162909767@nixpkgs.nixlore.dev>
In-Reply-To: <418547.patch.56248dcf3b66@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev> <418547.patch.56248dcf3b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#discussion_r2162909767
X-GitHub-Login: vbgl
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

Please remove this line. It makes no sense for a newly introduced package.

Can you please let CI run to completion so that we get a full build log on darwin. Thanks.
