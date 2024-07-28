From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.21.1
Date: Sun, 28 Jul 2024 20:47:10 +0000
Message-ID: <324293.rc1694322285@nixpkgs.nixlore.dev>
In-Reply-To: <324293.patch.1ef3d6fd9f94@nixpkgs.nixlore.dev>
References: <324293@nixpkgs.nixlore.dev> <324293.patch.1ef3d6fd9f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324293#discussion_r1694322285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +
> +    hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
> +  };
> +  build-system = [

```suggestion
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
  };

  build-system = [
```
