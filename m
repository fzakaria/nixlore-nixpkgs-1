From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyasynchat: fix tests
Date: Mon, 03 Feb 2025 09:11:31 +0000
Message-ID: <378792.c2630365043@nixpkgs.nixlore.dev>
In-Reply-To: <378792@nixpkgs.nixlore.dev>
References: <378792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378792#issuecomment-2630365043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So many rebuilds?  For this attribute you apparently need `null` and not empty string.
