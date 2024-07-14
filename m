From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Sun, 14 Jul 2024 05:29:51 +0000
Message-ID: <294314.rc1677026254@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1643337079@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1643337079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1677026254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -0,0 +1,125 @@
> +{
> +  lib,
> +  asciidoc,

I'm concerned it can not work as intended. I will try to seek the PR I tried this and it didn't work.

edit:

https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1676370619
