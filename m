From: "jonhoo" <jonhoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_cargo-hakari:_0.9.33_=E2=86=92_0.9.35?=
Date: Mon, 06 Jan 2025 13:51:44 +0000
Message-ID: <371399.rc1904177003@nixpkgs.nixlore.dev>
In-Reply-To: <371399.rc1904175608@nixpkgs.nixlore.dev>
References: <371399@nixpkgs.nixlore.dev> <371399.rc1904175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371399#discussion_r1904177003
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-hakari/package.nix b/pkgs/by-name/ca/cargo-hakari/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.9.35";
>  
>    src = fetchFromGitHub {
>      owner = "guppy-rs";
>      repo = "guppy";
>      rev = "cargo-hakari-${version}";
> -    sha256 = "sha256-oJZiGXsOl00Bim/olYYSqt/p3j6dTw25IURcwdXYrAo=";
> +    sha256 = "sha256-xMgNk82U32AtMeZJ8v2M0faHLAPkXrdIJHwOJcqE9m8=";

See also https://github.com/NixOS/nixpkgs/pull/331244 which I think updates both
