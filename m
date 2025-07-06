From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 06 Jul 2025 17:23:06 +0000
Message-ID: <420888.c3042249569@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3042249569
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not looked at this in detail yet but:

1) Rumors are that newer versions of m1n1 will require Rust to build in all cases. I don't think that's a big deal for us but let's wait until we figure that out.

2) We still need a custom kernel to boot and we will not be up-streaming a particular kernel into nixpkgs, so the utility of this is not immediate to me, especially if we are removing the utilities that would be useful on another system

So I think stuff might need some more baking time
