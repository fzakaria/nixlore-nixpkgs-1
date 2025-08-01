From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier-plugin-sql-cst: init at 0.12.2
Date: Fri, 01 Aug 2025 01:25:41 +0000
Message-ID: <376044.rc2246685858@nixpkgs.nixlore.dev>
In-Reply-To: <376044.patch.d0e1fd731217@nixpkgs.nixlore.dev>
References: <376044@nixpkgs.nixlore.dev> <376044.patch.d0e1fd731217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376044#discussion_r2246685858
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix b/pkgs/by-name/pr/prettier-plugin-sql-cst/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  src = fetchFromGitHub {
> +    owner = "nene";
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-00d5cm6upvUga46r75r5GNQ1aFgNwC4w125kAjJcH2w=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "nene";
    repo = "prettier-plugin-sql-cst";
    tag = "v${finalAttrs.version}";
    hash = "sha256-00d5cm6upvUga46r75r5GNQ1aFgNwC4w125kAjJcH2w=";
  };
```
