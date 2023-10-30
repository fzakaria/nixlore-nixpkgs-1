From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libbap:_2020-11-25_=E2=86=92_2022-07-13?=
Date: Mon, 30 Oct 2023 09:39:41 +0000
Message-ID: <263212.rc1375925635@nixpkgs.nixlore.dev>
In-Reply-To: <263212.patch.af6873dfa196@nixpkgs.nixlore.dev>
References: <263212@nixpkgs.nixlore.dev> <263212.patch.af6873dfa196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263212#discussion_r1375925635
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbap/default.nix b/pkgs/development/libraries/libbap/default.nix
> @@ -3,20 +3,15 @@
>  
>  stdenv.mkDerivation {
>    pname = "libbap";
> -  version = "master-2020-11-25";
> +  version = "master-2022-07-13";

```suggestion
  version = "unstable-2022-07-13";
```
