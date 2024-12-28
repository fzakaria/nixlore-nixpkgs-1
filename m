From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Sat, 28 Dec 2024 00:14:27 +0000
Message-ID: <368171.c2564111302@nixpkgs.nixlore.dev>
In-Reply-To: <368171@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#issuecomment-2564111302
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that the added complexity is very minimal, and since we can't build from source, I think it's worthwhile to at least provide platform-specific binaries instead of bundled ones
