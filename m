From: "purpole" <purpole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccmhunter: Init at 1.0.6-unstable-2024-10-30
Date: Thu, 07 Nov 2024 16:15:29 +0000
Message-ID: <353121.rc1832966238@nixpkgs.nixlore.dev>
In-Reply-To: <353121.rc1832363157@nixpkgs.nixlore.dev>
References: <353121@nixpkgs.nixlore.dev> <353121.rc1832363157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353121#discussion_r1832966238
X-GitHub-Login: purpole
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

Yes, during my testing / building of the packages, it was a required package that was not listed within `requirements.txt`.

But, it seems that this was only by mistake (https://github.com/garrettfoster13/sccmhunter/issues/75) and the dependency has since then been removed (https://github.com/garrettfoster13/sccmhunter/commit/4c6669e0f2fbaf9ed9f96edb8eac0bc0f41cf28b).

Should I bump the commit rev to a newer commit where `requests-kerberos` is not included anymore?
