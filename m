From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snmpsim: init at 1.1.7
Date: Sat, 23 Nov 2024 11:59:22 +0000
Message-ID: <357596.rc1855181066@nixpkgs.nixlore.dev>
In-Reply-To: <357596.patch.717d47f31e7f@nixpkgs.nixlore.dev>
References: <357596@nixpkgs.nixlore.dev> <357596.patch.717d47f31e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357596#discussion_r1855181066
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snmpsim/default.nix b/pkgs/development/python-modules/snmpsim/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lextudio/snmpsim";
> +    description = "SNMP Simulator";
> +    platforms = platforms.unix;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ aviallon ];

```suggestion
  meta = {
    homepage = "https://github.com/lextudio/snmpsim";
    description = "SNMP Simulator";
    platforms = lib.platforms.unix;
    license = lib.licenses.bsd2;
    maintainers = with lib.maintainers; [ aviallon ];
```
