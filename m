From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] foundationdb: make operational on nixos
Date: Thu, 10 Apr 2025 13:24:56 +0000
Message-ID: <379091.c2792963103@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091#issuecomment-2792963103
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i would be happy id we could merge your work first. if the package was broken and is still broken after this PR we could mark it as broken and still update it?

Fair enough. I'm going to try updating it again and see if I can trace down this segfault one more time - otherwise we'll mark it broken.

In the meantime, @onny if you rebase on top of this PR I'm happy to cherry-pick from you (as you prefer).
