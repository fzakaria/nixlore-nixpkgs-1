From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.anndata: init at 0.11.4
Date: Sat, 21 Jun 2025 01:36:49 +0000
Message-ID: <418562.rc2159813424@nixpkgs.nixlore.dev>
In-Reply-To: <418562.patch.755e1298b9ad@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev> <418562.patch.755e1298b9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562#discussion_r2159813424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "scverse";
> +    repo = "anndata";
> +    tag = version;
> +    hash = "sha256-9RDR0veZ8n2sq0kUbAkS2nP57u47cQxmubzuWWYBKBY=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
