From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.doubleratchet: init at 1.1.0
Date: Wed, 07 May 2025 13:43:51 +0000
Message-ID: <402718.rc2077672107@nixpkgs.nixlore.dev>
In-Reply-To: <402718.patch.eb434087ee8d@nixpkgs.nixlore.dev>
References: <402718@nixpkgs.nixlore.dev> <402718.patch.eb434087ee8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402718#discussion_r2077672107
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doubleratchet/default.nix b/pkgs/development/python-modules/doubleratchet/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cryptography
> +    pydantic
> +    typing-extensions
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

Aside from this, everything looks good.

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
  ];
```
