From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenconfig: init at 0.1.0
Date: Wed, 30 Oct 2024 07:25:13 +0000
Message-ID: <334104.rc1822025606@nixpkgs.nixlore.dev>
In-Reply-To: <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
References: <334104@nixpkgs.nixlore.dev> <334104.patch.ed9d23079539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334104#discussion_r1822025606
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenconfig/package.nix b/pkgs/by-name/sc/screenconfig/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "jceb";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-X1Mz8UbOOW/4LM9IZoG/kbwv2G0EppTsacKapQMChkc=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python3Packages.toml

```suggestion
    python3.pkgs.toml
```
