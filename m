From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.123.8 -> 0.124.0
Date: Fri, 22 Mar 2024 14:55:26 +0000
Message-ID: <296555.c2015279832@nixpkgs.nixlore.dev>
In-Reply-To: <296555@nixpkgs.nixlore.dev>
References: <296555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296555#issuecomment-2015279832
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `buildGo121Module` and `buildGo122Module` are producing a different `vendorHash`

That would make sense. Does `buildGoModule` got recently « linked » to `buildGo122Module` in place of `buildGo121Module`?
That would explain the hash mismatch.

If this is the case, we should expect other Go packages to be broken…
