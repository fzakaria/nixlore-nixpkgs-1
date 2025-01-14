From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:11:20 +0000
Message-ID: <373563.rc1914564978@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914564978
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    clang
> +    pyyaml
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    cd bindings/python
> +    ${python.interpreter} tests.py

```suggestion
    runHook preCheck

    cd bindings/python
    ${python.interpreter} tests.py
    
    runHook postCheck
```
