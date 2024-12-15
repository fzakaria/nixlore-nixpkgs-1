From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustls-libssl: init at 0.2.1
Date: Sun, 15 Dec 2024 14:55:08 +0000
Message-ID: <363932.rc1885730917@nixpkgs.nixlore.dev>
In-Reply-To: <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
References: <363932@nixpkgs.nixlore.dev> <363932.patch.95897d2b15c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363932#discussion_r1885730917
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustls-libssl/package.nix b/pkgs/by-name/ru/rustls-libssl/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      -e "s|${openssl.out}|$out|g" \
> +      -e "s|${openssl.dev}|$dev|g" \
> +      $dev/lib/pkgconfig/*.pc
> +  '';
> +
> +  meta = {
> +    description = "Partial reimplementation of the OpenSSL 3 libssl ABI using rustls";
> +    homepage = "https://github.com/rustls/rustls-openssl-compat";

```suggestion
    homepage = "https://github.com/rustls/rustls-openssl-compat";
    changelog = "https://github.com/rustls/rustls-openssl-compat/releases";
```
(or link to version if you prefer)
