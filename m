From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-visualiser: use propagated build inputs
Date: Fri, 03 Jan 2025 13:44:17 +0000
Message-ID: <370573.r2529105526@nixpkgs.nixlore.dev>
In-Reply-To: <370573@nixpkgs.nixlore.dev>
References: <370573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370573#pullrequestreview-2529105526
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, thanks! The only remaining user of `librdf_raptor`is Ardour 6 which is supposed to be able to use Raptor 2 as well, even if it’s currently broken, right? I think we could unpin it there and remove the package entirely after this.

This package is on an outdated version and it seems like for some years now it’s mainly been getting sporadic bumps and adjustments from people handling compiler upgrade or dependency issues rather than caring about the software itself. I wonder if we should consider removing it; @MarcWeber @orivej-nixos are you still interested in maintaining this package?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
