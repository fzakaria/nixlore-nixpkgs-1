From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swayfx-unwrapped
Date: Thu, 23 Jan 2025 18:06:35 +0000
Message-ID: <375862.c2610605850@nixpkgs.nixlore.dev>
In-Reply-To: <375862@nixpkgs.nixlore.dev>
References: <375862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375862#issuecomment-2610605850
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related: https://github.com/swaywm/sway/pull/8470
this is the PR in sway that fixes this issue. Because swayfx is a bit behind, this happens to be fine on sway and breaking on swayfx where that fix was not yet included. I'll have a poke at merging a similar fix on swayfx.
