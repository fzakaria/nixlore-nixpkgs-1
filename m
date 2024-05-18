From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isisdl: init at 1.3.20
Date: Sat, 18 May 2024 23:34:12 +0000
Message-ID: <312629.rc1605911966@nixpkgs.nixlore.dev>
In-Reply-To: <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
References: <312629@nixpkgs.nixlore.dev> <312629.patch.62ec584ddfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312629#discussion_r1605911966
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isisdl/package.nix b/pkgs/by-name/is/isisdl/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "1.3.20";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-s0vGCJVSa6hf6/sIhzmaxpziP4izoRwcZfxvm//5inY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  pyproject = true;
  
  dependencies = with python3Packages; [
```
