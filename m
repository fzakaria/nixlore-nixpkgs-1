From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set version tests as true
Date: Sun, 18 May 2025 22:56:09 +0000
Message-ID: <408522.rc2094647799@nixpkgs.nixlore.dev>
In-Reply-To: <408522.patch.e28feab8d866@nixpkgs.nixlore.dev>
References: <408522@nixpkgs.nixlore.dev> <408522.patch.e28feab8d866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408522#discussion_r2094647799
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

There is one remaining version check for 29: https://github.com/NixOS/nixpkgs/blob/07cfbb7185995b9d1667b52037c1cc8f7c53aff6/pkgs/applications/editors/emacs/make-emacs.nix#L173.  Do you indent to leave that untouched?
