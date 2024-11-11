From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmp: init at 1.1.1
Date: Mon, 11 Nov 2024 13:06:40 +0000
Message-ID: <329351.rc1836644548@nixpkgs.nixlore.dev>
In-Reply-To: <329351.patch.acfeff6d5439@nixpkgs.nixlore.dev>
References: <329351@nixpkgs.nixlore.dev> <329351.patch.acfeff6d5439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329351#discussion_r1836644548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmp/package.nix b/pkgs/by-name/cb/cbmp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # - use `prefetch-npm-deps` package for src hash
> +  # - use `npm install --package-lock-only`
> +  #   in the cbmp repo for package-lock generation
> +  # - update npmDepsHash
> +
> +  src = fetchFromGitHub {
> +    owner = "ful1e5";
> +    repo = pname;

```suggestion
    repo = "cbmp";
```
