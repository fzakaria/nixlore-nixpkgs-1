From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Sun, 17 Nov 2024 22:18:18 +0000
Message-ID: <356677.rc1845673812@nixpkgs.nixlore.dev>
In-Reply-To: <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev> <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#discussion_r1845673812
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -3378,22 +3403,22 @@ buildLuarocksPackage {
> [...]
> +    sha256 = "0r9cp5w824mmn3hmcwjcga182sa25hyvnkk81025hn49jfgr2hps";
>    }).outPath;
>    src = fetchFromGitHub {
>      owner = "teal-language";
>      repo = "tl";
> -    rev = "v0.15.3";
> -    hash = "sha256-nkwPYI4uB1rTtcBsZ7TKNPusWXtXViyBDSkiL9UH+Wo=";
> +    rev = "v0.24.1";

`refs/tags/v0.24.1`
