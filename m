From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages: 1.0.0-alpha.6 -> 1.0.0-alpha.7
Date: Thu, 24 Apr 2025 20:36:10 +0000
Message-ID: <401497.r2792430411@nixpkgs.nixlore.dev>
In-Reply-To: <401497@nixpkgs.nixlore.dev>
References: <401497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401497#pullrequestreview-2792430411
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would be nice to have one commit per package, but failing that, should be squashed into a single commit, because the way it's structured at the moment, there's an intermediate state where things will be broken due to patches being removed before the update.
