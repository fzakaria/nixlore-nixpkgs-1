From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 02:53:17 +0000
Message-ID: <329008.c2241945679@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2241945679
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still only see one commit in this PR.

My network delayed. Apologies for the technical failure.

> Since it is an important part for updating MELPA packages, tests must be done before this can be merged. I may not be able to do the test because my network is not very good.

I am not sure, but if "run the update scripts inside elisp-packages" can be regarded as a test, I believe I can do it.

The only problem is that, as far as I know, the scripts fail in my current flake setup.

I am doing some tests in my spare notebook, installing NixOS from scratch without flakes.
