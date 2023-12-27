From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpa2nix: update to work with Emacs HEAD
Date: Wed, 27 Dec 2023 07:36:56 +0000
Message-ID: <276943.c1870032565@nixpkgs.nixlore.dev>
In-Reply-To: <276943@nixpkgs.nixlore.dev>
References: <276943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276943#issuecomment-1870032565
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to rebuild all the emacs packages okay on my `aarch64-darwin` machine, with the exception of those few with failing native portions (like elisp-ffi) which would not have been affected by this change.

Here's an example of the problem this fixes in the wild btw: https://github.com/purcell/nix-emacs-ci/actions/runs/7328520844/job/19956927982
