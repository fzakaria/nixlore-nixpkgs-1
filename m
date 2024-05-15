From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-udev-rules: 2021-09-10 -> 2024-02-12
Date: Wed, 15 May 2024 20:21:34 +0000
Message-ID: <311899.rc1602199666@nixpkgs.nixlore.dev>
In-Reply-To: <311899.rc1602191673@nixpkgs.nixlore.dev>
References: <311899@nixpkgs.nixlore.dev> <311899.rc1602191673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311899#discussion_r1602199666
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ledger-udev-rules/default.nix b/pkgs/os-specific/linux/ledger-udev-rules/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "ledger-udev-rules";
> -  version = "unstable-2021-09-10";
> +  version = "0-unstable-2024-05-15";

> Why the `0-`?

Thats a relatively new convention that Scrumplex mentioned in his review: https://github.com/NixOS/nixpkgs/pull/311899#discussion_r1601450578
