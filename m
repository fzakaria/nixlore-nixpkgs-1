From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Sat, 27 Jul 2024 00:30:52 +0000
Message-ID: <329008.c2253676080@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2253676080
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`updater-emacs.nix` is only used when updating MELPA (unstable and stable).  So to test this PR, only running `update-melpa` is enough.

Or you do not even need to run anything to test, if the built result of `promise` and `semaphore` is the same bit-by-bit.
