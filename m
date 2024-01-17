From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruteforce-salted-openssl: init at 1.4.2
Date: Wed, 17 Jan 2024 00:11:30 +0000
Message-ID: <281308.rc1454237489@nixpkgs.nixlore.dev>
In-Reply-To: <281308.patch.32b6b2eb7847@nixpkgs.nixlore.dev>
References: <281308@nixpkgs.nixlore.dev> <281308.patch.32b6b2eb7847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281308#discussion_r1454237489
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruteforce-salted-openssl/package.nix b/pkgs/by-name/br/bruteforce-salted-openssl/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Try to find the password of file encrypted with OpenSSL";
> +    homepage = "https://github.com/glv2/bruteforce-salted-openssl";
> +    changelog = "https://github.com/glv2/bruteforce-salted-openssl/blob/${src.rev}/NEWS";
> +    license = licenses.gpl3Only;

License is [`GPLv3+`](https://github.com/glv2/bruteforce-salted-openssl/blob/master/src/bruteforce-salted-openssl.c#L7C1-L10C36).

```suggestion
    license = licenses.gpl3Plus;
```
