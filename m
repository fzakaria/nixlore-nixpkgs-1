From: "pastly" <pastly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Tue, 25 Jun 2024 01:35:17 +0000
Message-ID: <321601.rc1651852166@nixpkgs.nixlore.dev>
In-Reply-To: <321601.rc1650191214@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.rc1650191214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1651852166
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, python312

... okay that didn't work. I've done it like these docs say. I finally figured out the right combo of `python___` stuff.
