From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: remove 28, update apps
Date: Mon, 20 Jan 2025 08:39:38 +0000
Message-ID: <374902.c2601759264@nixpkgs.nixlore.dev>
In-Reply-To: <374902@nixpkgs.nixlore.dev>
References: <374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374902#issuecomment-2601759264
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, apologies for that!
I think I somehow failed to do so this time and the change seemed trivial enough to move forward. Again, sorry for the inconvenience and additional work you had! Thank you @dotlambda for taking care of the update (ftr, #375239).

> I don't have that much experience with Nixpkgs, but is it possible to add some sort of check to prevent something like this from happening in the future?

So while the test would've caught this, I do think it's reasonable to change the structure here a bit: it doesn't really make sense to have the notify_push app in here automatically updated if the server-side gets updated differently.
