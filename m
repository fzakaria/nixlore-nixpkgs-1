From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elisp updates
Date: Thu, 14 Mar 2024 07:24:25 +0000
Message-ID: <268477.c1996728774@nixpkgs.nixlore.dev>
In-Reply-To: <268477@nixpkgs.nixlore.dev>
References: <268477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268477#issuecomment-1996728774
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for extreme late response, but I think this one is conservative enough.

This builds on top of #295805, and updates elisp packages. The change in `update-defaults.py` is same as before, as the script fails without.

Still unsure how to get `gleam-ts-mode` in nixpkgs since it is in non-default branch, also unsure if the built grammar will be available to emacs itself during runtime so `gleam-ts-mode` can make use of it if pulled via use-package.

@AndersonTorres please take a look whenever possible.
