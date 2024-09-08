From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-weather: init at 0.0.3
Date: Sun, 08 Sep 2024 20:18:56 +0000
Message-ID: <340518.rc1749347405@nixpkgs.nixlore.dev>
In-Reply-To: <340518.rc1749338787@nixpkgs.nixlore.dev>
References: <340518@nixpkgs.nixlore.dev> <340518.rc1749338787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340518#discussion_r1749347405
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  buildInputs =
> +    [
> +      openssl
> +      installShellFiles
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libiconv
> +      darwin.apple_sdk.frameworks.Security

Thanks! Addressed by https://github.com/NixOS/nixpkgs/compare/5658c35d7fa10816a0d11d283ab197f6b7070a78..227afc48a21338210db6ff24945f926076a1bff8
