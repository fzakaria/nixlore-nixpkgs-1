From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 15:12:16 +0000
Message-ID: <284361.rc1703252349@nixpkgs.nixlore.dev>
In-Reply-To: <284361.patch.f1791e44bb1f@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.patch.f1791e44bb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703252349
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectra/default.nix b/pkgs/development/python-modules/spectra/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [ "spectra" ];
> +
> +  meta = with lib; {
> +    description = "Easy color scales and color conversion for Python";
> +    homepage = "https://github.com/jsvine/spectra";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ edmundmiller ];

```suggestion
    maintainers = with lib.maintainers; [ edmundmiller ];
```
