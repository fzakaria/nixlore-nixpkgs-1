From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs with appliance by default
Date: Thu, 28 Mar 2024 09:53:14 +0000
Message-ID: <278954.c2024803355@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954#issuecomment-2024803355
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about patching supermin upstream like [suggested by main dev](https://github.com/NixOS/nixpkgs/issues/37540#issuecomment-374902245) or bypass supermin and use out tooling to directly create an image.
https://github.com/NixOS/nixpkgs/blob/9aa8130ed3ad2de99e87c4244eeaf324a65784d1/nixos/lib/make-disk-image.nix#L213-L218
with this second solution we could have even smaller images than with supermin.

EDIT: thanks for those hints through codebase.
