From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 00:57:38 +0000
Message-ID: <365681.rc1887759490@nixpkgs.nixlore.dev>
In-Reply-To: <365681.rc1887622089@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.rc1887622089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887759490
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown/package.nix b/pkgs/by-name/ma/markitdown/package.nix
> @@ -0,0 +1,4 @@
> +{ python3Packages }:

it can be used as a library, i'd suggest you to move to python-modules instead then the python libraries can be deconstructed instead of using python3Packages
