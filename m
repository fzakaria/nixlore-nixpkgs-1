From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: fix btrfs images
Date: Mon, 03 Feb 2025 04:05:18 +0000
Message-ID: <378579.c2629854960@nixpkgs.nixlore.dev>
In-Reply-To: <378579@nixpkgs.nixlore.dev>
References: <378579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378579#issuecomment-2629854960
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's understandable. I avoided cross compilation because it always seemed to rebuild a lot more packages locally than fetching native ones from the cache in the past, but maybe that was an issue on my end. Binfmt has been fast enough if I didn't need to compile any big packages, but I'll see about cross compilation again.
