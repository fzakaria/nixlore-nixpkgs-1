From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 18:53:20 +0000
Message-ID: <317959.c2156139435@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2156139435
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Another pattern I found is a `comment = description` with a `let … in` block. I went ahead and updated, i.e. removed those changes to `description`, the commits in this PR; let's see what ofborg says about this.

Until I'm able to reliably and "correctly" run `./maintainers/scripts/rebuild-amount.sh` would you, @mweinelt, or someone else might be so kind to run it on my behalf to see which rebuilds remain?
