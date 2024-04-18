From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.clang: fix libLTO.dylib path
Date: Thu, 18 Apr 2024 11:37:19 +0000
Message-ID: <304350.c2063658027@nixpkgs.nixlore.dev>
In-Reply-To: <304350@nixpkgs.nixlore.dev>
References: <304350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304350#issuecomment-2063658027
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode Do you want this in 24.05?

It would be nice, but it’s only half the fix to LTO on Darwin. The other half is the ld64 upgrade, which is probably too big for 24.05. I’m still working through getting all the Darwin channel blockers to build.
