From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergogen: init at 4.1.0
Date: Fri, 28 Mar 2025 23:38:02 +0000
Message-ID: <393730.rc2019580279@nixpkgs.nixlore.dev>
In-Reply-To: <393730.rc2017750599@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev> <393730.rc2017750599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730#discussion_r2019580279
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17862,4 +17862,6 @@ with pkgs;
>    rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
>      flutter = flutter324;
>    };
> +
> +  ergogen = nodePackages.ergogen;

In order to add something to nodePackages you put it [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/aliases.nix), but that is deprecated "Deprecated aliases - for backward compatibility." This package should just be at the top level.
