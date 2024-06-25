From: "pastly" <pastly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Tue, 25 Jun 2024 01:13:21 +0000
Message-ID: <321601.rc1651830403@nixpkgs.nixlore.dev>
In-Reply-To: <321601.rc1650191214@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.rc1650191214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1651830403
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, python312

I believe I have addressed this one correctly. It's the main thing I doubt myself on regarding your latest feedback.

I didn't do it like your link instructs b/c it seemed like other packages in all-packages.nix with the same problem were using `python312Packages.callPackage` to solve it.
