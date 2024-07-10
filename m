From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hglib: 2.6.2 -> 2.6.2-unstable-2024-06-17
Date: Wed, 10 Jul 2024 01:03:22 +0000
Message-ID: <325681.c2219273030@nixpkgs.nixlore.dev>
In-Reply-To: <325681@nixpkgs.nixlore.dev>
References: <325681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325681#issuecomment-2219273030
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. two packages failing is due to `python3Packages.glean-sdk` failed to build.
just squash two commits into one

`python3Packages.python-hglib: 2.6.2 -> 2.6.2-unstable-2024-06-17`
