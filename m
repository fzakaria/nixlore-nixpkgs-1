From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Thu, 17 Apr 2025 19:10:53 +0000
Message-ID: <394028.c2813809771@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#issuecomment-2813809771
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2hexed Yeah, in addition to what you are saying, if we *really* were to go with the convention of not installing the package then we'd have to revert all of [these](https://search.nixos.org/options?channel=24.11&sort=relevance&type=packages&query=programs.*.enable) as well for consistency.
