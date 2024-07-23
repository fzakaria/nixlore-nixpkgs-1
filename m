From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 23 Jul 2024 07:16:47 +0000
Message-ID: <294314.rc1687549870@nixpkgs.nixlore.dev>
In-Reply-To: <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.patch.45131772f94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1687549870
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  asciidoc,
> +  asciidoc-full,

This can be squashed to the `by-name` transition commit IMO.
