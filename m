From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Sat, 17 May 2025 01:16:32 +0000
Message-ID: <405980.c2887926225@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2887926225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait? So there's no network namespace on darwin?

No idea. But at least the Nix sandbox can't make use of it afaik.
