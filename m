From: "markusscherer" <markusscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle: 2.4.1 -> 2.5
Date: Wed, 21 May 2025 20:16:02 +0000
Message-ID: <392748.c2899126450@nixpkgs.nixlore.dev>
In-Reply-To: <392748@nixpkgs.nixlore.dev>
References: <392748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392748#issuecomment-2899126450
X-GitHub-Login: markusscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could (most probably) actually fix the issue in darwin by now by including this patch https://github.com/souffle-lang/souffle/pull/2540

Do the packaging guidelines say something about that? (pro: it works, con: it's not exactly upstream 2.5 anymore).

On a related note: If we're fast enough, could souffle 2.5 still land in 25.05?
