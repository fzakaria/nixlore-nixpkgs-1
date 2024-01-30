From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libunwind: fixes for exotic platforms
Date: Tue, 30 Jan 2024 12:03:44 +0000
Message-ID: <278817.c1916695324@nixpkgs.nixlore.dev>
In-Reply-To: <278817@nixpkgs.nixlore.dev>
References: <278817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278817#issuecomment-1916695324
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the meta.badPlatforms pattern is just written incorrectly — it's supposed to apply to a certain set of musl platforms, but it actually seems to be applying to all musl platforms.
