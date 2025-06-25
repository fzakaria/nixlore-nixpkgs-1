From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: drop
Date: Wed, 25 Jun 2025 17:44:31 +0000
Message-ID: <419922.r2959111433@nixpkgs.nixlore.dev>
In-Reply-To: <419922@nixpkgs.nixlore.dev>
References: <419922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419922#pullrequestreview-2959111433
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems like they did have an attempt to move away from electron completely (to PyQtEngine)/rewrite the browser 

https://github.com/catalystdevorg/catalyst5

but it hasn't seen any commits in 8 months either.   
probably a good idea to drop it for now, and even if the project comes back it's probably better to package that from scratch (and properly build it from source)

Reviewed-by: griffi-gh <griffi-gh@users.noreply.github.com>
