From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 19:09:34 +0000
Message-ID: <312268.c2125561306@nixpkgs.nixlore.dev>
In-Reply-To: <312268@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#issuecomment-2125561306
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary mitigation measure, we can require users to pass in only one font package, forcing Steam to use and only use this font package. Passing in more than two fonts will inevitably cause greater confusion.
