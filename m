From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: add enableTPM2 option and tpm2-tss library
Date: Thu, 06 Mar 2025 20:25:17 +0000
Message-ID: <387637.rc1984004017@nixpkgs.nixlore.dev>
In-Reply-To: <387637.rc1983726058@nixpkgs.nixlore.dev>
References: <387637@nixpkgs.nixlore.dev> <387637.rc1983726058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387637#discussion_r1984004017
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
> @@ -5,6 +5,7 @@
>  , systemd, pam
>  , curl
>  , enableTNC            ? false, trousers, sqlite, libxml2
> +, enableTPM2           ? true, tpm2-tss

I thought it's a small enough change, not adding that many dependency to just enable it. but we can also disable by default and then provide a `strongswanTPM` similar to `strongswanTNC`.
