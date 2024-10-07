From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Mon, 07 Oct 2024 11:02:16 +0000
Message-ID: <281707.c2396604110@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#issuecomment-2396604110
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's leave this PR open and see what others think.

Guess no one else cares :)

FWIW, I've been using `(lsp-mode.overrideAttrs (_: { LSP_USE_PLISTS = true; }))` myself and it works fine, so I guess we can close this.
