From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: install gn-mode.el as well
Date: Mon, 19 Aug 2024 13:56:55 +0000
Message-ID: <333261.c2296646103@nixpkgs.nixlore.dev>
In-Reply-To: <333261@nixpkgs.nixlore.dev>
References: <333261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333261#issuecomment-2296646103
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is not needed, since [Melpa already includes gn-mode](https://melpa.org/#/gn-mode) and in Nixpkgs we generate Elisp packages from Melpa database.

(Further, I do not remember cmake installing elisp files; the same situation applies here, [cmake-mode is on MELPA](https://melpa.org/#/cmake-mode).)
