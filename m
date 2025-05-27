From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-language-platform: 2025-04-02 -> 2025-07-21
Date: Tue, 27 May 2025 09:40:59 +0000
Message-ID: <406775.rc2108729465@nixpkgs.nixlore.dev>
In-Reply-To: <406775.rc2108715918@nixpkgs.nixlore.dev>
References: <406775@nixpkgs.nixlore.dev> <406775.rc2108715918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406775#discussion_r2108729465
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
> @@ -14,14 +14,14 @@ let
>  
>    hashes = {
>      linux-aarch64-unknown-linux-gnu = "sha256-i6XsOK8csrJ/9TDzltA7mGjdutLZONFiYGV5tqSCy8o=";
> -    linux-x86_64-unknown-linux-gnu = "sha256-XK3DPWIdPDoIL10EATa8p1bnlpZaOzOdU0LnuKbj++E=";
> +    linux-x86_64-unknown-linux-gnu = "sha256-IZV7IytgGzhgHNIlVuOsC6m6koOhUiP9PIeNsRZbcU0=";
>      macos-aarch64-apple-darwin = "sha256-8e5duQYDVFyZejMjuZPuWhg1on3CBku9eBuilG5p1BY=";
>      macos-x86_64-apple-darwin = "sha256-dnouUBUUAkMr1h+IJWYamxmk8IC7JdeIUS9/YI0GzOU=";
>    };

yes, there should be a custom update script. and these hashes should be moved to a hashes.json file for eg. for ease of writing the update script.

https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/er/erlang-language-platform/package.nix

so far only you caught it and did the proper updates
