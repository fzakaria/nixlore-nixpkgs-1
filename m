From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Wed, 12 Feb 2025 12:41:48 +0000
Message-ID: <370468.c2653603861@nixpkgs.nixlore.dev>
In-Reply-To: <370468@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#issuecomment-2653603861
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a nix specific issue. Sillytavern copy assets from its folder, while in nix they're read-only. Maybe I need to make PR to upstream.

Okay, thank you for the explanation.

We could otherwise patch it in the nix package if SillyTavern uses a central function for copying it's assets.
