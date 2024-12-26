From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Thu, 26 Dec 2024 17:29:15 +0000
Message-ID: <368048.rc1898032659@nixpkgs.nixlore.dev>
In-Reply-To: <368048.r2523369274@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev> <368048.r2523369274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#discussion_r1898032659
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/fix-deps-for-new-electron.patch b/pkgs/by-name/ta/tabby-terminal/fix-deps-for-new-electron.patch
> @@ -0,0 +1,434 @@
> +diff --git a/app/package.json b/app/package.json

Hmm. Patching a lot of lockfiles in a very active project feels perilous. Maybe we should just wait for upstream to update?
