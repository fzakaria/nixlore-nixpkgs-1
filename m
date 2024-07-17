From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.7.5
Date: Wed, 17 Jul 2024 14:40:16 +0000
Message-ID: <324244.rc1681179797@nixpkgs.nixlore.dev>
In-Reply-To: <324244.patch.2cb9c4d94c3b@nixpkgs.nixlore.dev>
References: <324244@nixpkgs.nixlore.dev> <324244.patch.2cb9c4d94c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324244#discussion_r1681179797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,67 @@
> [...]
> +    wrapGAppsHook3
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    webkitgtk
> +    stdenv.cc.cc

Isn't cc.cc included by default in the stdenv?
