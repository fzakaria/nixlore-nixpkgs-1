From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kopf: init at 1.37.5
Date: Sun, 30 Mar 2025 16:06:52 +0000
Message-ID: <393742.rc2020191709@nixpkgs.nixlore.dev>
In-Reply-To: <393742.rc2020122461@nixpkgs.nixlore.dev>
References: <393742@nixpkgs.nixlore.dev> <393742.rc2020122461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393742#discussion_r2020191709
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  disabledTestPaths = [
> +    # Module astpath unavailable in nixpkgs
> +    "tests/admission/test_certificates.py"
> +    "tests/e2e/test_examples.py"
> +
> +    #Module certbuilder unavailable in nixpkgs

I'm pretty sure we can ignore this, it doesn't really affect anything
