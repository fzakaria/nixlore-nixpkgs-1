From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: 1.4.1 -> 1.5.0
Date: Sun, 28 Apr 2024 06:09:28 +0000
Message-ID: <306956.c2081348870@nixpkgs.nixlore.dev>
In-Reply-To: <306956@nixpkgs.nixlore.dev>
References: <306956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306956#issuecomment-2081348870
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bunch of updates:
- removed the now-unnecessary .git hack
- pulled in patchelf-unstable to add rustc-demangle instead of LD_LIBRARY_PATH shenanigans
- added binutils
- moved PATH changes to go last instead of first, so user-added perf/binutils win
