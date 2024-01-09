From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 09 Jan 2024 14:26:01 +0000
Message-ID: <279789.r1811263804@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#pullrequestreview-1811263804
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works correctly with nice logging. Only nitpick i have is to document this specific handling of `lib/firmware/edid` somewhere. As it might not be clear to an end user that edids are required to be put into the `edid` folder to function correctly.

Reviewed-by: soupglasses <soupglasses@users.noreply.github.com>
