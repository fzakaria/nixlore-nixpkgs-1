From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.hickle
Date: Thu, 27 Mar 2025 00:22:47 +0000
Message-ID: <393416.c2756053736@nixpkgs.nixlore.dev>
In-Reply-To: <393416@nixpkgs.nixlore.dev>
References: <393416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393416#issuecomment-2756053736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is a [PR upstream that fixes it](https://github.com/telegraphic/hickle/pull/186)

I suggest you open a PR that uses `fetchpatch` to apply that patch.
