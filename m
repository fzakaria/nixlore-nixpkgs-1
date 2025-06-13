From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 3.3.0 -> 3.4.0
Date: Fri, 13 Jun 2025 16:52:33 +0000
Message-ID: <416457.c2970956900@nixpkgs.nixlore.dev>
In-Reply-To: <416457@nixpkgs.nixlore.dev>
References: <416457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416457#issuecomment-2970956900
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, it will use the pinned nixpkgs instance on that branch, yes. I always enter the shell on master. It doesn't really matter which branch you're on when starting nixpkgs-review to review a PR anyway.

I still agree though - better to have it available on stable branches in nix-shell as well.
