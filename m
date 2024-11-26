From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Tue, 26 Nov 2024 17:52:43 +0000
Message-ID: <359102.c2501587986@nixpkgs.nixlore.dev>
In-Reply-To: <359102@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#issuecomment-2501587986
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be impossible to use on stable releases, unless maybe `cache.nixos.org` gets the download in time and it is served from there from then on. I don't know if that would happen for an `unfree` download like this

Hydra does not build and cache unfree packages, not even redistributable ones (see #83884). Therefore we could not count on cache.nixos.org caching the DMG file at all — because it won't.
