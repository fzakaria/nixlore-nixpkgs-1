From: "Person1873" <Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 09:08:13 +0000
Message-ID: <354700.rc1835321886@nixpkgs.nixlore.dev>
In-Reply-To: <354700.rc1835319585@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.rc1835319585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835321886
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/default.nix b/pkgs/by-name/dw/dwlmsg/default.nix
> @@ -0,0 +1,16 @@
> +let

the default.nix here defines what dwlmsg means to nix-build.
I'm not sure how I would do this without the default.nix.

the package.nix when included in your configuration.nix builds and installs without the default.nix at all
