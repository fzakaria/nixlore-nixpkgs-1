From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Wed, 11 Nov 2026 12:40:04 +0000
Message-ID: <343470.c6796063767@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6796063767
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some people prefer a single long running instance so per-project settings might need more user configuration (like Emacs having to integrate with direnv)

FYI, I use [envrc][1] for this and it works pretty well.  An alternative package is https://github.com/wbolster/emacs-direnv.

[1]: https://github.com/purcell/envrc/
