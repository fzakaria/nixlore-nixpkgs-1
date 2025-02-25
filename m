From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Failed to load steamui.so
Date: Tue, 25 Feb 2025 19:10:52 +0000
Message-ID: <384622.c2683019262@nixpkgs.nixlore.dev>
In-Reply-To: <384622@nixpkgs.nixlore.dev>
References: <384622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384622#issuecomment-2683019262
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been unable to repro this with a minimal fresh config, however the issue returns, when the mentioned kernel is in use. Removing it, or updating to a newer one has fixed the issue for both of us.

That said, this can be closed either way, as it's not a nixpkgs issue, unlike what I've assumed from [#351023](https://github.com/NixOS/nixpkgs/issues/351023)
