From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Emacs updates and QOL cleanups
Date: Sun, 21 Sep 2025 04:19:44 +0000
Message-ID: <331060.c3315488701@nixpkgs.nixlore.dev>
In-Reply-To: <331060@nixpkgs.nixlore.dev>
References: <331060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331060#issuecomment-3315488701
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. emacsPackages is an alias of emacs.pkgs
2. We prefer MELPA over MELPA stable following upstream MELPA.  This will not be changed in the near future.  See related discussion in the upstream: www.github.com/melpa/melpa/issues/6656
