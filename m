From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Fri, 26 Jul 2024 11:28:24 +0000
Message-ID: <326672.rc1692929766@nixpkgs.nixlore.dev>
In-Reply-To: <326672.patch.e73ced37f5af@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev> <326672.patch.e73ced37f5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1692929766
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc-latex-environment/default.nix b/pkgs/development/python-modules/pandoc-latex-environment/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preCheck = ''
> +    export PATH="$PATH:${pandoc}/bin"
> +  '';
> +
> +  meta = {
> +    description = "Pandoc filter for adding LaTeX environement on specific div";

```suggestion
    description = "Pandoc filter for adding LaTeX environment on specific div";
```
