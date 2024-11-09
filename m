From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.harlequin-mysql: init at 0.3.0
Date: Sat, 09 Nov 2024 04:15:15 +0000
Message-ID: <353633.rc1835271217@nixpkgs.nixlore.dev>
In-Reply-To: <353633.patch.67ccf5a8ae5a@nixpkgs.nixlore.dev>
References: <353633@nixpkgs.nixlore.dev> <353633.patch.67ccf5a8ae5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353633#discussion_r1835271217
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-mysql/default.nix b/pkgs/development/python-modules/harlequin-mysql/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # as harlequin-mysql requires harlequin which requires harlequin-mysql
> +  doCheck = false;
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];
> +
> +  meta = {
> +    description = "A Harlequin adapter for MySQL";

```suggestion
    description = "Harlequin adapter for MySQL";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
`meta.description` should not be started with the definite or an indefinite article.
