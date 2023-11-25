From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 01:51:54 +0000
Message-ID: <269551.rc1404701840@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404195395@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404195395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404701840
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    #include <stdio.h>
> +
> +    int main() {
> +      fwrite(message, sizeof(unsigned char), message_len, stderr);
> +      return 1;
> +    }
> +    EOF

Eh, not much simpler, honestly. And I like that it's self-contained.
