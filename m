From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/titaniumenv: Drop broken files
Date: Thu, 11 Jan 2024 13:40:02 +0000
Message-ID: <279886.rc1448881612@nixpkgs.nixlore.dev>
In-Reply-To: <279886.patch.9d5b48721d61@nixpkgs.nixlore.dev>
References: <279886@nixpkgs.nixlore.dev> <279886.patch.9d5b48721d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279886#discussion_r1448881612
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghc-mod/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghc-mod/default.nix

I think this file is not referenced/used due to a refactor error in https://github.com/NixOS/nixpkgs/commit/96b0956aeefa40741b65dcf5d57deb741ec3bba0#diff-0f535ac756b70363a4f536c415865a08b5d9ed08140f63e6ee7b68cda5ff46d7R7

cc author of that PR @AndersonTorres
