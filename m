From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: 3.62 -> 3.63
Date: Fri, 28 Mar 2025 08:40:15 +0000
Message-ID: <393903.c2760564956@nixpkgs.nixlore.dev>
In-Reply-To: <393903@nixpkgs.nixlore.dev>
References: <393903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393903#issuecomment-2760564956
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried removing recursion by using `finalAttrs` but I kept getting an error saying "expected a set but got a function." Maybe something to do with `buildPythonApplication`?

Yes, `finalAttrs` is not available for `buildPython*
