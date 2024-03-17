From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Sun, 17 Mar 2024 11:29:10 +0000
Message-ID: <276937.rc1527478680@nixpkgs.nixlore.dev>
In-Reply-To: <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev> <276937.patch.dfb3450e0286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#discussion_r1527478680
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "egara";
> +    repo = "buttermanager";
> +    rev = version;
> +    hash = "sha256-MLYJt7OMYlTFk8FCAlZJ1RGlFFXKfeAthWGp4JN+PfY=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
