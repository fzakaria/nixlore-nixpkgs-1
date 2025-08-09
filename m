From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgv: init at 0.0.1
Date: Sat, 09 Aug 2025 09:32:44 +0000
Message-ID: <396728.rc2264632289@nixpkgs.nixlore.dev>
In-Reply-To: <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
References: <396728@nixpkgs.nixlore.dev> <396728.patch.d7c789aa1836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396728#discussion_r2264632289
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tgv/package.nix b/pkgs/by-name/tg/tgv/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
