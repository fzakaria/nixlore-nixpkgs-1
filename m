From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gaphor: 2.8.2 -> 2.26.0
Date: Fri, 16 Aug 2024 09:11:31 +0000
Message-ID: <316688.rc1719579303@nixpkgs.nixlore.dev>
In-Reply-To: <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev> <316688.patch.62f735b8e168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688#discussion_r1719579303
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/better-exceptions/default.nix b/pkgs/development/python-modules/better-exceptions/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit version;
> +    hash = "sha256-5Oa8GERNXwTm6JSxA4Hl6SHT1UQkBBgWLH21fp6zRTs=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Pretty and more helpful exceptions in Python, automatically.";
> +    homepage = "https://github.com/qix-/better-exceptions";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
