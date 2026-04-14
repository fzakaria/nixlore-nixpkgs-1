From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks: init at 0.1.7
Date: Tue, 14 Apr 2026 07:08:56 +0000
Message-ID: <424406.rc3077690985@nixpkgs.nixlore.dev>
In-Reply-To: <424406.rc2816980172@nixpkgs.nixlore.dev>
References: <424406@nixpkgs.nixlore.dev> <424406.rc2816980172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424406#discussion_r3077690985
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  templFoks = buildPackages.templ.overrideAttrs (old: {
> +    pname = "templ-foks";
> +    version = "0.3.833";
> +    src = old.src.override {
> +      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
> +    };
> +    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
> +  });

Yes, that would be much better.
