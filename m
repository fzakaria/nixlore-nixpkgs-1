From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Fri, 05 Jul 2024 03:56:04 +0000
Message-ID: <310373.c2210070365@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2210070365
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @Scrumplex's examples above, putting `src` into the inputs this way is superior. I would totally support an RFC wanting to allow doing that.

Well I am doing some experiments, and indeed it is way superior:

https://github.com/NixOS/nixpkgs/pull/322093
https://github.com/NixOS/nixpkgs/pull/321056
