From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Sat, 17 Aug 2024 13:59:48 +0000
Message-ID: <316688.rc1720780842@nixpkgs.nixlore.dev>
In-Reply-To: <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev> <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#discussion_r1720780842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -26,5 +28,6 @@ buildPythonPackage rec {
>      description = "Pretty and more helpful exceptions in Python, automatically.";
>      homepage = "https://github.com/qix-/better-exceptions";
>      license = lib.licenses.mit;
> +    maintainers = lib.maintainers.alex-nt;

```suggestion
    maintainers = [ lib.maintainers.alex-nt ];
```
