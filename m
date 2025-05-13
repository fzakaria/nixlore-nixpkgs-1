From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlspool: init at 0.9.7
Date: Tue, 13 May 2025 07:24:41 +0000
Message-ID: <406600.rc2086110074@nixpkgs.nixlore.dev>
In-Reply-To: <406600.patch.f98793419d93@nixpkgs.nixlore.dev>
References: <406600@nixpkgs.nixlore.dev> <406600.patch.f98793419d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406600#discussion_r2086110074
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  arpa2cm,
> +  arpa2common,
> +  db,
> +  gnutls,
> +  ldns,
> +  libidn2,

unused

```suggestion
```
