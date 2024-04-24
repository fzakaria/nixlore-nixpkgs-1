From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_{10..17}: remove
Date: Wed, 24 Apr 2024 16:11:01 +0000
Message-ID: <306575.c2075316984@nixpkgs.nixlore.dev>
In-Reply-To: <306575@nixpkgs.nixlore.dev>
References: <306575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306575#issuecomment-2075316984
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2.19 - 2.22: I'm not really sure what the next stable nix for nixpkgs will be and at least 2.19 seems to work relatively well for me. Anyways, touching those seems way more controversial than touching 2.10-2.17, so I'll skip that for now.

OTOH given that these are effectively dead, fixes will only land on master, i.e. new releases.
I'm not sure what to do here, opinions?

For now I think I'd prefer to leave the scope of that PR as-is since that change seems to be the most obvious one (to me at least).
