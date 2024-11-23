From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snmpsim: init at 1.1.7
Date: Sat, 23 Nov 2024 12:06:45 +0000
Message-ID: <357596.rc1855182370@nixpkgs.nixlore.dev>
In-Reply-To: <357596.patch.717d47f31e7f@nixpkgs.nixlore.dev>
References: <357596@nixpkgs.nixlore.dev> <357596.patch.717d47f31e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357596#discussion_r1855182370
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snmpsim/default.nix b/pkgs/development/python-modules/snmpsim/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lextudio/snmpsim";
> +    description = "SNMP Simulator";
> +    platforms = platforms.unix;

```suggestion
```
`buildPythonPackage` sets `meta.platforms = lib.platforms.uinx` by default.
