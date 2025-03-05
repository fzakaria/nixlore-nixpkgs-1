From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: version 0.38.3 fails to build
Date: Wed, 05 Mar 2025 19:41:57 +0000
Message-ID: <387345.c2701900430@nixpkgs.nixlore.dev>
In-Reply-To: <387345@nixpkgs.nixlore.dev>
References: <387345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387345#issuecomment-2701900430
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to be persistent - I'm experiencing it as a result of both `neomutt ` and `aerc` being in Home Manager. I'll try again, but this time without the NixOS cache, just to see if that makes a difference.

I'm getting problems with having it through an emacs dependency too. Can't currently rebuild without commenting it out.
*EDIT*: Actually a whole pile of stuff in emacs seems goosed just now, might be an additional issue.
