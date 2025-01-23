From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stract: 0-unstable-2024-09-14 -> 0-unstable-2024-12-11
Date: Thu, 23 Jan 2025 22:19:36 +0000
Message-ID: <376162.rc1927756804@nixpkgs.nixlore.dev>
In-Reply-To: <376162.rc1927720484@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev> <376162.rc1927720484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162#discussion_r1927756804
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
> @@ -1,36 +1,71 @@
> [...]
> +  nativeBuildInputs = [
> +    curl
> +    pkg-config
> +  ];
>    buildInputs = [
> +    oniguruma
>      openssl
>      curl

openssl is still necessary, but curl isn't. I removed it from here and the nativeBuildInputs.
