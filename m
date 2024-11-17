From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Sun, 17 Nov 2024 22:18:00 +0000
Message-ID: <356677.rc1845673785@nixpkgs.nixlore.dev>
In-Reply-To: <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev> <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#discussion_r1845673785
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -3280,22 +3305,22 @@ buildLuarocksPackage {
> [...]
> +    sha256 = "11ps1hgkgli4sf9gcj7pin4kbc5w0yck0daig1ghqssn2q9m2x5l";
>    }).outPath;
>    src = fetchFromGitHub {
>      owner = "teal-language";
>      repo = "teal-language-server";
> -    rev = "67b5d7cad60b9df472851a2c61591f2aab97da47";
> -    hash = "sha256-fUuOjJrwpLU1YoJm3yn+X15ioRf4GZoi6323On1W2Io=";
> +    rev = "main";

same here, it needs pinning
