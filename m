From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-sasl: init at 0.6.2
Date: Tue, 17 Jun 2025 16:00:20 +0000
Message-ID: <417583.rc2152638137@nixpkgs.nixlore.dev>
In-Reply-To: <417583.patch.f620e43a08b7@nixpkgs.nixlore.dev>
References: <417583@nixpkgs.nixlore.dev> <417583.patch.f620e43a08b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417583#discussion_r2152638137
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-sasl/default.nix b/pkgs/development/python-modules/pure-sasl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    pname = "pure-sasl";
> +    inherit version;
> +    hash = "sha256-U8E1X12pXiuFssyaavQ1UY7cIMgRk/qg7qZf3INROPQ=";
> +  };
> +
> +  pythonImportsCheck = [ "puresasl" ];
> +

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

```

https://github.com/thobbs/pure-sasl
