From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: use latest shapely
Date: Wed, 22 Nov 2023 19:55:06 +0000
Message-ID: <268277.c1823428249@nixpkgs.nixlore.dev>
In-Reply-To: <268277@nixpkgs.nixlore.dev>
References: <268277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268277#issuecomment-1823428249
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, darn. Now I'm starting to see how keeping this old version of shapely can evolve into a maintenence headache for other stuff in nixpkgs.

Let me know if you'd like some help introducing a pinned geos as well. I also think that if this turns into a third thing we need to pin just to keep kikit happy, I could see us pushing back upstream and saying this package is at risk of getting dropped/being marked broken in nixpkgs. Maybe that'll encourage them to upgrade geometry engines... :crossed_fingers:
