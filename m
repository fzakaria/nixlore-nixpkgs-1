From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Mon, 17 Mar 2025 12:12:18 +0000
Message-ID: <387337.c2729261311@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2729261311
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I see. I used `useFetchCargoVendor = true` and `cargoLock`.
Works now, thanks a lot 👍🏽
