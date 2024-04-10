From: "npatsakula" <npatsakula@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Wed, 10 Apr 2024 15:58:22 +0000
Message-ID: <302427.rc1559712435@nixpkgs.nixlore.dev>
In-Reply-To: <302427.patch.92c5e1ddd6fd@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev> <302427.patch.92c5e1ddd6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#discussion_r1559712435
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
> @@ -1,19 +1,19 @@
> -version : builtins.getAttr version {
> -  "2.0.0" = {
> +version: builtins.getAttr version {
> + "2.2.2" = {

```suggestion
 "2.2.2" = {
     aarch64-darwin-cpu = {
      name = "libtorch-macos-arm64-2.2.2.zip";
      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.2.2.zip";
      hash = "sha256-zXviMxGW0wpJDIbb++qaJLL8OwJPuT38KqRRXkEFGeA=";
    };
```

Hello @pinpox! `aarch64` support snippet ^
