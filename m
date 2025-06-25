From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 07:55:26 +0000
Message-ID: <419473.r2957041857@nixpkgs.nixlore.dev>
In-Reply-To: <419473@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#pullrequestreview-2957041857
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yea, I think this approach is better. It's the same thing that I'm doing in #345207, but that PR can't land because it drops clevis support and doesn't have tests. Until that's done, this is probably worth doing with what we already have.
