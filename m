From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-ttf: enable plutosvg integration
Date: Tue, 24 Jun 2025 20:54:48 +0000
Message-ID: <419684.r2955298785@nixpkgs.nixlore.dev>
In-Reply-To: <419684@nixpkgs.nixlore.dev>
References: <419684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419684#pullrequestreview-2955298785
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The diff itself looks fine, and it does seem to build on all platforms. It also seems it won't break cross.

`plutosvg` itself is a relatively new lib, whether its maintenance stays adequate is something the future will tell. I do see the point of using the upstream defaults though, which is why i agree with this change. if it breaks, we can enable it again.

`plutosvg` maintenance in nixpkgs obviously also needs doing, but it has update script and you are listed as maintainer, so that sounds fine to me too.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
