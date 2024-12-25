From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux Hardened Kernel unavailable config options from vanilla trakcing issue
Date: Wed, 25 Dec 2024 16:59:48 +0000
Message-ID: <365700.c2561952178@nixpkgs.nixlore.dev>
In-Reply-To: <365700@nixpkgs.nixlore.dev>
References: <365700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365700#issuecomment-2561952178
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RANDSTRUCT seems to actually not be that random in nixpkgs, so perhaps we could turn it off? https://github.com/NixOS/nixpkgs/blob/cfeb7de067cb4fee49f7fef528e28d69c0dacb9a/pkgs/os-specific/linux/kernel/randstruct-provide-seed.patch#L9
