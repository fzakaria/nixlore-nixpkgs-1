From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.references: use `runNixOSTest` instead of `nixosTest`
Date: Sun, 17 Mar 2024 21:40:54 +0000
Message-ID: <292759.c2002626474@nixpkgs.nixlore.dev>
In-Reply-To: <292759@nixpkgs.nixlore.dev>
References: <292759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292759#issuecomment-2002626474
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe my suggestion was more complicated than needed.
> It looks pretty good now!

Your suggestion was valid, as I initially wanted to make the attribute path relocatable/overridable, and your suggestion was a cleaner approach to achieve it.

Later I found that such desire not only complicate the implementation but also compromise overridabilty of the test case itself, so here it is.
