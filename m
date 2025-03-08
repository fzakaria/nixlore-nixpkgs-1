From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sat, 08 Mar 2025 17:46:32 +0000
Message-ID: <384912.rc1986123864@nixpkgs.nixlore.dev>
In-Reply-To: <384912@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986123864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18214,4 +18214,8 @@ with pkgs;
>    rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
>      flutter = flutter324;
>    };
> +
> +  libvisual-full = callPackage ../by-name/li/libvisual/package.nix {

Please try to sort this somewhere and don't append it at the end. If we would be doing that all the time we would have constant merge conflicts.
