From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.22.1887 -> 0.22.2008
Date: Sat, 14 Jun 2025 14:10:41 +0000
Message-ID: <409582.c2972784670@nixpkgs.nixlore.dev>
In-Reply-To: <409582@nixpkgs.nixlore.dev>
References: <409582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409582#issuecomment-2972784670
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not a review to this pr but this package definition is missing meta.platforms

`buildDotnetModule` sets `meta.platforms` by default, so we don't need to set it unless the package targets specific platforms.
