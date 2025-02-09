From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 24.12.3 -> 25.1.2
Date: Sun, 09 Feb 2025 13:22:08 +0000
Message-ID: <375991.rc1948105050@nixpkgs.nixlore.dev>
In-Reply-To: <375991.patch.075a0b3f4b27@nixpkgs.nixlore.dev>
References: <375991@nixpkgs.nixlore.dev> <375991.patch.075a0b3f4b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375991#discussion_r1948105050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
> @@ -24,7 +24,7 @@ let
>        {
>          # curl -Lfs https://github.com/trezor/trezor-suite/releases/download/v${version}/latest-linux{-arm64,}.yml | grep ^sha512 | sed 's/: /-/'
>          aarch64-linux = "sha512-erNWQTaj/WWoqy3TO7wb+ijQkwXjqfCjqvQN6/9gCVjbHswURWHX36P0rJg9vuQu6odi5EKtooDusIxjIUkQzA==";
> -        x86_64-linux = "sha512-Zd+Ou3YUymlKr5lOTdWEZVdCbz3cIJx3Ho65AGDUXkNXfOrCc0v9faE8Np/9TkpJDWWqjjUoTJkkvsbapiMOOQ==";
> +        x86_64-linux = "sha512-BP8rCOzgeuDzyVhi4NFkuMpo1hP/Om6vPsZjXValFbwPTULxNKa+J7kVYjYOFzRvhqV5mOvmdu5a/3OJ/qSOIQ==";

aarch64 hash not updated.
