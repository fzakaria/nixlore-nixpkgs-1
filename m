From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: some apps crash when connected screen is turned off and back on
Date: Sun, 01 Jun 2025 10:27:42 +0000
Message-ID: <412073.c2926985732@nixpkgs.nixlore.dev>
In-Reply-To: <412073@nixpkgs.nixlore.dev>
References: <412073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412073#issuecomment-2926985732
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and sorry - missed the first question.

> How frequent are these crashes?

Like initially reported, for Qt apps it's 100% reproducible in the scenario described - turning a screen off and on again (apps crash when the screen gets turned back on). And this also happens when screens get turned off and woken up automatically, like with default powermanagement settings.
