From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 13:08:41 +0000
Message-ID: <277694.r1801981725@nixpkgs.nixlore.dev>
In-Reply-To: <277694@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#pullrequestreview-1801981725
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I dont believe this PR currently works, since the `postInstall` attribute isn't passed down to the actual derivation.

Lastly this doesn't appear to be a version-specific problem, so it should probably be applied universally.
