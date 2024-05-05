From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.25.0
Date: Sun, 05 May 2024 16:40:13 +0000
Message-ID: <280260.c2094871681@nixpkgs.nixlore.dev>
In-Reply-To: <280260@nixpkgs.nixlore.dev>
References: <280260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280260#issuecomment-2094871681
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at CI again, it does seem like x64 Linux is building successfully! So the hash is platform-specific...
I'll rent out an arm64 VPS to do comparisons next week.
I also see that the inclusion of autoPatchelf broke MacOS support, but I wonder if the whole patch is necessary on non-NixOS/Linux systems?
It could also be an idea to do the patching step while building the actual kluctl derivation instead of the vendor one. There platform-specific output would be expected, I think.
