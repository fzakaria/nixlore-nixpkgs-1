From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: update comments and add 1.1 deprecation notice
Date: Sun, 21 Apr 2024 20:56:27 +0000
Message-ID: <280756.rc1573914437@nixpkgs.nixlore.dev>
In-Reply-To: <280756.patch.96a6e86adc3c@nixpkgs.nixlore.dev>
References: <280756@nixpkgs.nixlore.dev> <280756.patch.96a6e86adc3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280756#discussion_r1573914437
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -258,7 +260,7 @@ in {
>      withDocs = true;
>      extraMeta = {
>        knownVulnerabilities = [
> -        "OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.05 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/"
> +        "OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.11 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/"

shouldn't this be "has reached its end of life" now?
