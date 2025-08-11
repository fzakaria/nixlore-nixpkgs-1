From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Mon, 11 Aug 2025 08:34:40 +0000
Message-ID: <393261.rc2266021310@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.833f9f9c2e4d@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.833f9f9c2e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2266021310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kicad-python/default.nix b/pkgs/development/python-modules/kicad-python/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    protoletariat
> +  ];
> +
> +  dependencies = [
> +    protobuf
> +    pynng
> +    mypy-protobuf
> +  ];

```suggestion
  ] ++ pythonOlder "3.13" typing-extensions;
```
