From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fichub-cli: init at 0.10.3
Date: Sun, 07 Jul 2024 07:48:22 +0000
Message-ID: <325173.rc1667630947@nixpkgs.nixlore.dev>
In-Reply-To: <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
References: <325173@nixpkgs.nixlore.dev> <325173.patch.aca2ed897385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325173#discussion_r1667630947
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fichub-cli/package.nix b/pkgs/by-name/fi/fichub-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-j/+VgiAgJuJJZlBiY/C//cyYELa/+z6pGkqL+Gi8pLE=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
