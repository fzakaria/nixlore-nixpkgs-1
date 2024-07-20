From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud28: 28.0.7 -> 28.0.8, nextcloud29: 29.0.3 -> 29.0.4
Date: Sat, 20 Jul 2024 19:35:23 +0000
Message-ID: <328171.c2241271434@nixpkgs.nixlore.dev>
In-Reply-To: <328171@nixpkgs.nixlore.dev>
References: <328171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328171#issuecomment-2241271434
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's one unresolved question though: what do we do with stable?

I don't see an issue with backporting all changes. We can exclude the change to the update script if you want.
