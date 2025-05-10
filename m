From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages_5: remove
Date: Sat, 10 May 2025 00:28:53 +0000
Message-ID: <378226.c2868144386@nixpkgs.nixlore.dev>
In-Reply-To: <378226@nixpkgs.nixlore.dev>
References: <378226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378226#issuecomment-2868144386
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That change looks fine to me, but I don't have ROCm hardware to verify (nor do I build for ROCm).

Thanks for taking a look.

I verified now that
* my commit does not change the derivation hashes for 2.9, both for cuda and ROCm,
* that the deprecation message works correctly for the older magma versions on ROCm, and
* that magma builds with ROCm enabled.
 
I think we're good to go.

EDIT: I'll still leave this as a draft for a few days though, for the other ROCm maintainers.
