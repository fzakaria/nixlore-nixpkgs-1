From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Wed, 07 Aug 2024 19:27:45 +0000
Message-ID: <332780.c2274196839@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2274196839
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get your point, but I still think it would be more convenient to have more apps available this way.

As for the license only vs. later the problem is that the allowed values are limited in https://github.com/nextcloud/appstore/blob/0681b16dc3fc6ac4bcce53a6c6ec1084a9f6c1d0/nextcloudappstore/api/v1/release/info.xsd#L368 and there is no way to differentiate them. It's not really the individual app developers that are failing to provide this information.
The reason for this is unclear to me, it seems the code was written a long time ago by an now ex-employee. This was probably an oversight the author didn't think about.

Another problem I see: It is possible to have an app with multiple licenses (not sure if that means dual-license or just parts with different licenses) and I don't think it is possible to provide multiple licenses in nix?
