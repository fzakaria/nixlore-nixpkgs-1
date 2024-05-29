From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 29 May 2024 18:35:04 +0000
Message-ID: <311770.c2138031425@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2138031425
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found a patch which can be applied unconditionally. There's some code which is missing in the Linux and Darwin configure paths but is present in, uh, most other operating systems which seems to produce this exact effect for some reason. I'm going to test it native on FreeBSD and Linux and cross on FreeBSD.
