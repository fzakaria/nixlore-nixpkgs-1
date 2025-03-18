From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 18:13:18 +0000
Message-ID: <384323.c2734295759@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2734295759
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we want to mess around with the numeric prefix: it is _very_ standard for the numeric prefix for unstable packages to be `0`. Usually it is `0-unstable-YYYY-MM-DD` but we're using `0-nightly-YYYY-MM-DD` because it happens to match closer to the ruffle tag. It is unfortunate if nix-env can't figure out which version is newer, but presumably it already can't, and unless something else in NixOS is already doing this I'd be hesitant to start doing it here first.

(Also: Ruffle _does_ plan to do a 1.0 release "soon" though I think the actual plan was to do it last year so I'm not sure when that might be coming.)
