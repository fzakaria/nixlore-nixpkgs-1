From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Wed, 22 Jan 2025 04:11:36 +0000
Message-ID: <375289.rc1924667348@nixpkgs.nixlore.dev>
In-Reply-To: <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1924667348
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix

This PR causes massive rebuilds.  Please target the staging branch.  https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
