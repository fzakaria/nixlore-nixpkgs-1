From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fitter, fitter: init at 1.8.0
Date: Thu, 14 Nov 2024 09:59:48 +0000
Message-ID: <355869.rc1841912672@nixpkgs.nixlore.dev>
In-Reply-To: <355869.patch.9715a1235a9d@nixpkgs.nixlore.dev>
References: <355869@nixpkgs.nixlore.dev> <355869.patch.9715a1235a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355869#discussion_r1841912672
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fitter/default.nix b/pkgs/development/python-modules/fitter/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pythonImportsCheck = [
> +    "fitter"
> +  ];
> +
> +  meta = {
> +    description = "Fit data to many distributions";
> +    homepage = "https://github.com/cokelaer/fitter";
> +    license = lib.licenses.gpl3Only;

```suggestion
    changelog = "https://github.com/cokelaer/fitter/releases/tag/v${version}";
    license = lib.licenses.gpl3Only;
```
