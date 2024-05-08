From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-native: 1.9.23 -> 1.9.24
Date: Wed, 08 May 2024 23:18:23 +0000
Message-ID: <309852.rc1594799351@nixpkgs.nixlore.dev>
In-Reply-To: <309852.patch.1fb74f82fbcd@nixpkgs.nixlore.dev>
References: <309852@nixpkgs.nixlore.dev> <309852.patch.1fb74f82fbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309852#discussion_r1594799351
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/native.nix b/pkgs/development/compilers/kotlin/native.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      getHash = arch: {
>        "macos-aarch64" = "1v1ld4nxa77vjxiz4jw5h29s8i4ghfbmq0d01r15i75pr46md8r7";
>        "macos-x86_64" = "05ywdhagj3qzjaw5sd94sgjk89dysky7d7lfqpwvc8s35v77rv8f";
> -      "linux-x86_64" = "1j2lpl1r7r30dgard6ia29n3qrsr98wb3qwpc80z4jh6k42qn6id";

Does'n update all the hashes
