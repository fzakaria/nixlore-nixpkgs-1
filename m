From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: install gn-mode.el as well
Date: Mon, 19 Aug 2024 14:54:14 +0000
Message-ID: <333261.c2296778170@nixpkgs.nixlore.dev>
In-Reply-To: <333261@nixpkgs.nixlore.dev>
References: <333261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333261#issuecomment-2296778170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you can pick the packages inside `pkgs/applications/editors/emacs/elisp-packages/` as inspiration.

agda2-mode and texpresso look very similar in this regard to gn-mode: elisp files inside a more general bundle.
