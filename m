From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycompliace: init at 0.0.1
Date: Fri, 16 Aug 2024 17:53:49 +0000
Message-ID: <335134.rc1720143750@nixpkgs.nixlore.dev>
In-Reply-To: <335134.patch.af637e8489f0@nixpkgs.nixlore.dev>
References: <335134@nixpkgs.nixlore.dev> <335134.patch.af637e8489f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335134#discussion_r1720143750
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycompliance/default.nix b/pkgs/development/python-modules/pycompliance/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "pycompliance" ];
> +
> +  meta = with lib; {
> +    description = "A simply library to represent compliance benchmarks as tree structures";
> +    homepage = "https://github.com/rhmdnd/pycompliance";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ tochiaha ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ tochiaha ];
```
