From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tappy: 3.1 -> 3.2.1
Date: Fri, 14 Mar 2025 08:01:06 +0000
Message-ID: <386142.rc1995055369@nixpkgs.nixlore.dev>
In-Reply-To: <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
References: <386142@nixpkgs.nixlore.dev> <386142.patch.b7799f56942d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386142#discussion_r1995055369
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
> @@ -42,6 +43,6 @@ buildPythonPackage rec {
>      changelog = "https://tappy.readthedocs.io/en/latest/releases.html";
>      mainProgram = "tappy";
>      license = licenses.bsd2;
> -    maintainers = with maintainers; [ sfrijters ];
> +    maintainers = with maintainers; [ ];

```suggestion
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ ];
```

please remove `with lib;`, https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2016454242
