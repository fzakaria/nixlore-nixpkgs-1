From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad{,-unwrapped,-data}: move to by-name
Date: Sat, 22 Mar 2025 13:20:30 +0000
Message-ID: <392048.rc2008771330@nixpkgs.nixlore.dev>
In-Reply-To: <392048.rc2008737407@nixpkgs.nixlore.dev>
References: <392048@nixpkgs.nixlore.dev> <392048.rc2008737407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392048#discussion_r2008771330
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroad-unwrapped/package.nix b/pkgs/by-name/ze/zeroad-unwrapped/package.nix
> @@ -4,7 +4,7 @@
>    perl,
>    fetchurl,
>    python3,
> -  fmt,
> +  fmt_9,

Switched back to overriding in top-level
