From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gensim: relax scipy dep, disable on 3.12
Date: Sun, 03 Nov 2024 07:22:26 +0000
Message-ID: <352711.c2453325854@nixpkgs.nixlore.dev>
In-Reply-To: <352711@nixpkgs.nixlore.dev>
References: <352711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352711#issuecomment-2453325854
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @tobim! Thanks for looking into this. I opened an issue for this failure a few days ago: https://github.com/NixOS/nixpkgs/issues/352593.

I've noticed that before the 4.3.2 -> 4.3.3 bump, the gensim build was fine and worked well for us. If I revert this PR and the following commit: https://github.com/NixOS/nixpkgs/commit/dadc8923ef109e6fddc42bea22e185a3ffab7856, it will build again.

We’re not too concerned about gensim's performance; could you possibly make it build with Python 3.12? Unfortunately, I don’t have much experience with python packaging or cpython.
