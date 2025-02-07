From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:07:44 +0000
Message-ID: <379118.rc1946500205@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.f6e9c847439a@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.f6e9c847439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946500205
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifdnfc-nci/package.nix b/pkgs/by-name/if/ifdnfc-nci/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "PC/SC IFD Handler based on linux_libnfc-nci";
> +    homepage = "https://github.com/StarGate01/ifdnfc-nci";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ stargate01 ];

```suggestion
    maintainers = with lib.maintainers; [ stargate01 ];
```
