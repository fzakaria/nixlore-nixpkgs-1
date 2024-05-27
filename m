From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] Revert "nixos/steam: add option fontPackages"
Date: Mon, 27 May 2024 18:23:14 +0000
Message-ID: <315120.c2133911818@nixpkgs.nixlore.dev>
In-Reply-To: <315120@nixpkgs.nixlore.dev>
References: <315120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315120#issuecomment-2133911818
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to revert, fixes coming soon, I'm working on it.

You're welcome to fix it on unstable, but it still needs to be reverted on 24.05. A breaking change is still a breaking change; we should not have such risky changes on a stable branch especially right before a release.
