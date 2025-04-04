From: "Tygo-van-den-Hurk" <Tygo-van-den-Hurk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergogen: init at 4.1.0
Date: Fri, 04 Apr 2025 08:52:45 +0000
Message-ID: <393730.rc2028390823@nixpkgs.nixlore.dev>
In-Reply-To: <393730.rc2017750599@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev> <393730.rc2017750599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730#discussion_r2028390823
X-GitHub-Login: Tygo-van-den-Hurk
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

okay thank you. Good to know for next contributions! :)

I've removed it from `pkgs/top-level/all-packages.nix`. Is there anything else I should change/do? Apart from making the checks pass of course.
