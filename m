From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-kcl: init at 0.9.0
Date: Fri, 21 Mar 2025 23:41:05 +0000
Message-ID: <391282.rc2008482462@nixpkgs.nixlore.dev>
In-Reply-To: <391282.patch.56844f9ee6d1@nixpkgs.nixlore.dev>
References: <391282@nixpkgs.nixlore.dev> <391282.patch.56844f9ee6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391282#discussion_r2008482462
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "kubectl-kcl";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kcl-lang";
> +    repo = pname;

repo = pname is an anti pattern
```suggestion
    repo = "kubectl-kcl";
```
