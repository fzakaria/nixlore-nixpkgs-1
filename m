From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 12:37:17 +0000
Message-ID: <330595.c2335174545@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2335174545
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the context.

According to https://github.com/NixOS/nixpkgs/pull/59189, it seems not using "the package.el protocol" to generate MELAP packages dates back to `melpa2nix` of `emacs2nix`.  I failed to find the reason in a quick search though.

To be clear, using "the package.el protocol" to generate MELAP packages basically means using `elpa2nix` of `emacs2nix` for the generation instead of dealing with recipes and building valid package tarballs.
