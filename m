From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Thu, 22 Feb 2024 18:55:09 +0000
Message-ID: <280382.rc1499750370@nixpkgs.nixlore.dev>
In-Reply-To: <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev> <280382.patch.7b7cebb5650e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#discussion_r1499750370
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-together/package.nix b/pkgs/by-name/gi/git-together/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-together";
> +  version = "v0.1.0-alpha.26";
> +
> +  src = fetchFromGitHub {
> +    owner = "kejadlen";
> +    repo = pname;

```suggestion
    repo = "git-together";
```
It's proffered to use the repo name directly instead of using the pname as substation.
