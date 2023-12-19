From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: 1.9.20 -> 1.9.21
Date: Tue, 19 Dec 2023 16:36:14 +0000
Message-ID: <274610.rc1431669953@nixpkgs.nixlore.dev>
In-Reply-To: <274610.patch.d846002d4008@nixpkgs.nixlore.dev>
References: <274610@nixpkgs.nixlore.dev> <274610.patch.d846002d4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274610#discussion_r1431669953
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      getHash = arch: {
>        "macos-aarch64" = "sha256-Yw6IO8pj0C9XHfzVshcovkoFBUXJ3KixhGoybBRFL2U=";
>        "macos-x86_64" = "sha256-mnDi8dMCDzGsdPdD1dw4YMBxAfo5FvwDJVU/ew70z9U=";
> -      "linux-x86_64" = "sha256-faMuBYUG5qj0N4vg5EcfWIC3UjXiPhFJuikzXVgNsjw=";
> +      "linux-x86_64" = "sha256-llVku1malSgzB74xlHOGth8N55UU6JSx8g9P5yju58w=";

Missing hashes for other than linux
