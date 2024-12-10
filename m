From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Tue, 10 Dec 2024 19:01:51 +0000
Message-ID: <363932.rc1878676803@nixpkgs.nixlore.dev>
In-Reply-To: <363932.rc1878379081@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev> <363932.rc1878379081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#discussion_r1878676803
X-GitHub-Login: stephank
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

That's great, thanks! I added you to both the package and test, hope that's okay. :)
