From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.elfeed: patch in curl program path
Date: Fri, 21 Mar 2025 14:50:43 +0000
Message-ID: <391824.r2706236521@nixpkgs.nixlore.dev>
In-Reply-To: <391824@nixpkgs.nixlore.dev>
References: <391824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391824#pullrequestreview-2706236521
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  Thanks.

Similar to https://github.com/NixOS/nixpkgs/pull/391808#issuecomment-2743583251, could you move `elfeed` [here](https://github.com/NixOS/nixpkgs/blob/dbe55c5905b2f6080ec97fc91affbfa50c8b7b66/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix#L1062-L1064)?
