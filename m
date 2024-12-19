From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-ctranslate2: 0.4.6 -> 0.5.1
Date: Thu, 19 Dec 2024 14:54:42 +0000
Message-ID: <366443.rc1892387679@nixpkgs.nixlore.dev>
In-Reply-To: <366443.rc1892041737@nixpkgs.nixlore.dev>
References: <366443@nixpkgs.nixlore.dev> <366443.rc1892041737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366443#discussion_r1892387679
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
> @@ -5,19 +5,16 @@
> [...]
>    nix-update-script,
>  }:
> -let
> +python3Packages.buildPythonApplication rec {
>    pname = "whisper-ctranslate2";
> -  version = "0.4.6";
> -in
> -python3Packages.buildPythonApplication {

Should I revert or this change doesn't bother you too much ?
