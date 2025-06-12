From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: init at 0.2-unstable-2025-05-05
Date: Thu, 12 Jun 2025 18:12:16 +0000
Message-ID: <414133.rc2143359808@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133#discussion_r2143359808
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/z3/default.nix b/pkgs/development/ocaml-modules/z3/default.nix
> @@ -1,46 +1,87 @@
> [...]
> +
> +  meta = {
> +    description = "OCaml API for the Z3 Theorem Prover";
> +    homepage = "https://github.com/Z3Prover/z3";
> +    changelog = "https://github.com/Z3Prover/z3/releases/tag/z3-${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [

Please add the NGI team as well!
