From: "lyynd" <lyynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Wed, 07 May 2025 12:18:49 +0000
Message-ID: <402399.c2858370685@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2858370685
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, DIRENV_CONFIG is not being set with what I wrote, it was set from my global environment. Sorry for misleading. I don't know why wrapping in `postBuild` does not work, it doesn't in `postInstall` either.
