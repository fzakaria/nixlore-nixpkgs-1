From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmctl: 1.14.7 -> 2.2.0
Date: Tue, 06 May 2025 12:52:58 +0000
Message-ID: <403384.rc2075411204@nixpkgs.nixlore.dev>
In-Reply-To: <403384.rc2072474385@nixpkgs.nixlore.dev>
References: <403384@nixpkgs.nixlore.dev> <403384.rc2072474385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403384#discussion_r2075411204
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmctl/package.nix b/pkgs/by-name/cm/cmctl/package.nix
> @@ -35,36 +31,25 @@ buildGoModule rec {
> [...]
> -      in Kubernetes clusters, and simplifies the process of obtaining, renewing
> -      and using those certificates.
> -
> -      It can issue certificates from a variety of supported sources, including
> -      Let's Encrypt, HashiCorp Vault, and Venafi as well as private PKI, and it
> -      ensures certificates remain valid and up to date, attempting to renew
> -      certificates at an appropriate time before expiry.
> +      cmctl is a command line tool that can help you manage cert-manager and

Updated to follow the new GitHub README description since the CLI tool has moved out of the main repo page.
