From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 18:59:43 +0000
Message-ID: <311770.c2113256089@nixpkgs.nixlore.dev>
In-Reply-To: <311770@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#issuecomment-2113256089
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches you linked are actually already being applied - they are 0001-Add-prototype-to-function-definitions.patch and expect-configure-c99.patch. None of the other patches in the fedora repo seem to matter for this issue. I'm fine with replacing things with other distros' patches, but I'll need someone to point me to some archives to look through. I have already looked at the freebsd-ports tree - all of its patches are too broad to apply.
