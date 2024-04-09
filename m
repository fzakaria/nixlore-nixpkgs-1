From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Tue, 09 Apr 2024 17:06:31 +0000
Message-ID: <302862.c2045699224@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2045699224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It evals, but as I alluded to on the revert PR it turns out to not be a good solution. It just chooses a font at random without really respecting fontconfig.

Interesting... I only have english fonts, so I lack the ability to e2e test this.
