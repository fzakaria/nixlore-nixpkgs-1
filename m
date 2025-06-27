From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gel: 7.3.0 -> 7.7.0
Date: Fri, 27 Jun 2025 02:00:52 +0000
Message-ID: <419762.rc2170544017@nixpkgs.nixlore.dev>
In-Reply-To: <419762.patch.ee6739c28d9f@nixpkgs.nixlore.dev>
References: <419762@nixpkgs.nixlore.dev> <419762.patch.ee6739c28d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419762#discussion_r2170544017
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
> @@ -16,13 +16,13 @@
> [...]
> +  version = "7.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "geldata";
>      repo = "gel-cli";
>      tag = "v${version}";
> -    hash = "sha256-tMbAU6tlyDcAzUQ8FK0Q0V+LgzHAazETtFuC050hObw=";
> +    hash = "sha256-4dFajTGYczolQXnpcRBPWCD68EUiPVDRGIMwGh/K2UY=";

```
error: hash mismatch in fixed-output derivation '/nix/store/72ghbp00ncsm1fw5n8sswkmgmxwdnbc4-source.drv':
         specified: sha256-4dFajTGYczolQXnpcRBPWCD68EUiPVDRGIMwGh/K2UY=
            got:    sha256-A4pKkWC3x+n7PXEZlvc9wL4pa/BG7kBk1vJnyTnVyek=

```
