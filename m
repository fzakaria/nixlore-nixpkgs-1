From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 25 Dec 2024 22:12:11 +0000
Message-ID: <368048.rc1897489333@nixpkgs.nixlore.dev>
In-Reply-To: <368048.rc1897471306@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.rc1897471306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1897489333
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/fix-app-version.patch b/pkgs/by-name/ta/tabby-terminal/fix-app-version.patch
> @@ -0,0 +1,13 @@
> +diff --git a/app/package.json b/app/package.json

Nope, since jq doesn't natively support in-place editing and the file might get corrupted
