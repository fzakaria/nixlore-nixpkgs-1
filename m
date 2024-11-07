From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Thu, 07 Nov 2024 20:31:20 +0000
Message-ID: <353121.rc1833330356@nixpkgs.nixlore.dev>
In-Reply-To: <353121.rc1832363157@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev> <353121.rc1832363157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#discussion_r1833330356
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccmhunter/package.nix b/pkgs/by-name/sc/sccmhunter/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cryptography
> +    impacket
> +    ldap3
> +    pandas
> +    pyasn1
> +    pyasn1-modules
> +    requests
> +    requests-kerberos

It seems the using rev currently does not have it anymore. It's ok to just remove this dependency here.

https://github.com/garrettfoster13/sccmhunter/blob/7f493d1499fec1a694d949d9de17f25acdb6a0a9/lib/attacks/admin.py
