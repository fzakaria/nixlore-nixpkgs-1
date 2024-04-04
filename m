From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/yazi: support plugins and flavors
Date: Thu, 04 Apr 2024 13:14:41 +0000
Message-ID: <295846.c2037187653@nixpkgs.nixlore.dev>
In-Reply-To: <295846@nixpkgs.nixlore.dev>
References: <295846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295846#issuecomment-2037187653
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want to replace the module with a wrapper? 

Not necessarily, we can have both if you maintain the module.

> Why is a wrapper preferred? 

Because it can be used outside nixos.

> Those args in the wrapper can't be documented and discovered and no one knows how to use them without reading the code

says who ? of course they can be documented, just look at the nixpkgs documentation. Not only that but it's a lot easier to test a wrapper than a module.
