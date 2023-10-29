From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naylib: init at 4.6.2
Date: Sun, 29 Oct 2023 17:31:23 +0000
Message-ID: <262728.rc1375479032@nixpkgs.nixlore.dev>
In-Reply-To: <262728.patch.bece0dd63743@nixpkgs.nixlore.dev>
References: <262728@nixpkgs.nixlore.dev> <262728.patch.bece0dd63743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262728#discussion_r1375479032
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/naylib/default.nix b/pkgs/development/nim-packages/naylib/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +nimPackages.buildNimPackage rec {
> +  pname = "naylib";
> +  version = "4.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "planetis-m";
> +    repo = "${pname}";

```suggestion
    repo = "naylib";
```
semantically different
