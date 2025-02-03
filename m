From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyasynchat: fix tests
Date: Mon, 03 Feb 2025 11:45:41 +0000
Message-ID: <378792.c2630718585@nixpkgs.nixlore.dev>
In-Reply-To: <378792@nixpkgs.nixlore.dev>
References: <378792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378792#issuecomment-2630718585
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some attributes have specific handling also for empty list or empty string, as it's ergonomic with `lib.optional*`, but apparently not this attribute (yet).
