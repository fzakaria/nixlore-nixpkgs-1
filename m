From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:07:19 +0000
Message-ID: <379118.rc1946499727@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.f6e9c847439a@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.f6e9c847439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946499727
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifdnfc-nci/package.nix b/pkgs/by-name/if/ifdnfc-nci/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    pcsclite
> +    libnfc-nci
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
