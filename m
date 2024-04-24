From: "cdunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] wps-fonts: add new font package for WPS Office
Date: Wed, 24 Apr 2024 13:35:55 +0000
Message-ID: <302040.c2074968651@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040#issuecomment-2074968651
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream author did not state how they obtained these font files, and I think their behavior may have violated the license. It's probably unwise to get these font files from them.

Ah, good point. Thanks. I'm not sure how to proceed with this then :disappointed: The fonts seem to have been recreated as [part of the wine project](https://github.com/wine-mirror/wine/tree/master/fonts) with the GPL license so I can see if these are compatible but I'm not sure about the complexity - both legally with the licenses and technically of using the "wrong" fonts - of using unofficially-named fonts.
