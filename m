From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnslink-std-go: init at 0.6.0
Date: Thu, 14 Nov 2024 13:24:36 +0000
Message-ID: <355907.rc1842216774@nixpkgs.nixlore.dev>
In-Reply-To: <355907.patch.2741505c85eb@nixpkgs.nixlore.dev>
References: <355907@nixpkgs.nixlore.dev> <355907.patch.2741505c85eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355907#discussion_r1842216774
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnslink-std-go/package.nix b/pkgs/by-name/dn/dnslink-std-go/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {
> +  pname = "dnslink";
> +  version = "0.6.0";

```suggestion
  version = "0.6.0";

```
