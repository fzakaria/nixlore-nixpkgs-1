From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zim-tools: 3.4.0 -> 3.5.0, fix build with icu76; zimlib: remove
Date: Sat, 08 Mar 2025 06:53:46 +0000
Message-ID: <387922.rc1986011207@nixpkgs.nixlore.dev>
In-Reply-To: <387922.patch.3e422330a39a@nixpkgs.nixlore.dev>
References: <387922@nixpkgs.nixlore.dev> <387922.patch.3e422330a39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387922#discussion_r1986011207
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zim-tools/package.nix b/pkgs/by-name/zi/zim-tools/package.nix
> @@ -9,33 +9,43 @@
>    file,
>    gumbo,
>    mustache-hpp,
> -  zimlib,
> +  libzim,
> +  icu76,

I assume you're pinning this so future updates of the default version don't break this package?
