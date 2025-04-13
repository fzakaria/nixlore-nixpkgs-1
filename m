From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Sun, 13 Apr 2025 12:14:28 +0000
Message-ID: <396295.c2799929197@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-2799929197
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe not something that helps you immediately, but those .so files should probably be .dylib files, as that is the darwin library format. I would start looking where they are built to see why you get .so files (as that usually indicates a linux build).
