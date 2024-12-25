From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 20:39:55 +0000
Message-ID: <368048.rc1897471469@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2522659028@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2522659028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897471469
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/fix-argv-prefix-splice.patch b/pkgs/by-name/ta/tabby-terminal/fix-argv-prefix-splice.patch
> @@ -0,0 +1,13 @@
> +diff --git a/app/lib/cli.ts b/app/lib/cli.ts

I wonder if this is avoidable if we set argv0 to node in the wrapper
