From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set version tests as true
Date: Sun, 18 May 2025 23:26:20 +0000
Message-ID: <408522.rc2094654581@nixpkgs.nixlore.dev>
In-Reply-To: <408522.rc2094647799@nixpkgs.nixlore.dev>
References: <408522@nixpkgs.nixlore.dev> <408522.rc2094647799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408522#discussion_r2094654581
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

I will not touch this check here.

This test controls the inclusion of an outdated patch, and it is covered by the commits below:

- https://github.com/NixOS/nixpkgs/pull/389689/commits/d9355372bfd3dc586468a2cc694730569eb05810
- https://github.com/NixOS/nixpkgs/pull/389689/commits/fea691eb5cbe34fd452dcfffd66cc095bcba8fe2

I think it is better to split them in another step.

Edit:

On the other hand, a new commit can be added in this PR. Let's see...
