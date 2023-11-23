From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Thu, 23 Nov 2023 03:01:21 +0000
Message-ID: <267335.r1745638976@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#pullrequestreview-1745638976
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm sure there must be a way for Nvidia not to require this oddity, but those are their problems. Given https://github.com/NixOS/nixpkgs/pull/267335#issuecomment-1823716950, I'd not wait with merging this into master.

I suppose we want this backported to 23.11 as well, maybe just not right away

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
