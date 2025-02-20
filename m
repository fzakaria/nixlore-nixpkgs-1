From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slipshow: init at 0.2.0
Date: Thu, 20 Feb 2025 21:24:49 +0000
Message-ID: <383700.rc1964359526@nixpkgs.nixlore.dev>
In-Reply-To: <383700.rc1964332013@nixpkgs.nixlore.dev>
References: <383700@nixpkgs.nixlore.dev> <383700.rc1964332013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383700#discussion_r1964359526
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ocamlPackages.ppx_sexp_conv
> +  ];
> +
> +  nativeBuildInputs = [ ocamlPackages.js_of_ocaml ];
> +
> +  meta = {
> +    homepage = "https://github.com/panglesd/slipshow/";
> +    description = "Engine for displaying slips, the next-gen version of slides";

Done
