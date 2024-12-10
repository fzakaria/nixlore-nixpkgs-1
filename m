From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Tue, 10 Dec 2024 16:04:09 +0000
Message-ID: <363932.rc1878379081@nixpkgs.nixlore.dev>
In-Reply-To: <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev> <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#discussion_r1878379081
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustls-libssl/package.nix b/pkgs/by-name/ru/rustls-libssl/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      $dev/lib/pkgconfig/*.pc
> +  '';
> +
> +  meta = {
> +    description = "partial reimplementation of the OpenSSL 3 libssl ABI using rustls";
> +    homepage = "https://github.com/rustls/rustls-openssl-compat";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ stephank ];

if you'd like to add a 2nd maintainer I'd be happy to volunteer. My GH nick is already in `lib.maintainers`.
