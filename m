From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Wed, 08 Jan 2025 15:31:58 +0000
Message-ID: <325545.rc1907378728@nixpkgs.nixlore.dev>
In-Reply-To: <325545.rc1907352590@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.rc1907352590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1907378728
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeCheckInputs = with python3Packages; [
> +    pytestCheckHook
> +    freezegun
> +    pytest-asyncio
> +    pytest-mock
> +    pytest-snapshot
> +  ];
> +

Since there are a lot of tests, should we perhaps store these in a separate file, similar to this?

https://github.com/NixOS/nixpkgs/blob/ff181dcf3e164124aa145e5053b9a31c0cae3566/pkgs/development/python-modules/manim/default.nix#L264-L265
