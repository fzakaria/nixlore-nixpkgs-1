From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchstack: change buildInputs to propagatedBuildInputs
Date: Mon, 14 Oct 2024 13:30:38 +0000
Message-ID: <348381.rc1799517657@nixpkgs.nixlore.dev>
In-Reply-To: <348381.patch.7559bbb74d64@nixpkgs.nixlore.dev>
References: <348381@nixpkgs.nixlore.dev> <348381.patch.7559bbb74d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348381#discussion_r1799517657
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-branchstack/default.nix b/pkgs/applications/version-management/git-branchstack/default.nix
> @@ -13,7 +13,7 @@ buildPythonApplication rec {
>      hash = "sha256-gja93LOcVCQ6l+Cygvsm+3uomvxtvUl6t23GIb/tKyQ=";
>    };
>  
> -  buildInputs = [
> +  propagatedBuildInputs = [

Now spelled `dependencies`:

```suggestion
  dependencies = [
```
