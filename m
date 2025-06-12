From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Thu, 12 Jun 2025 01:00:32 +0000
Message-ID: <405037.rc2141328040@nixpkgs.nixlore.dev>
In-Reply-To: <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.patch.c82059a33556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2141328040
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "typedload";
> +  version = "2.37";
> +  pyproject = true;
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "ltworf";
> +    repo = pname;

```suggestion
    repo = "typedload";
```

This is part of nixpkgs style guide to avoid 
- #277994
