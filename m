From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: don't override meta.position
Date: Thu, 25 Jul 2024 13:16:16 +0000
Message-ID: <329900.c2250300338@nixpkgs.nixlore.dev>
In-Reply-To: <329900@nixpkgs.nixlore.dev>
References: <329900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329900#issuecomment-2250300338
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can find both good and bad cases in the diff, i reckon most of the bad ones come from `inherit (some-package) meta` which now becomes a major foot-gun
