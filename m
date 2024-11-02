From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: use `asmc` on x86 Linux
Date: Sat, 02 Nov 2024 16:03:28 +0000
Message-ID: <353157.c2453032326@nixpkgs.nixlore.dev>
In-Reply-To: <353157@nixpkgs.nixlore.dev>
References: <353157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353157#issuecomment-2453032326
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the alternative would be to just disable `USE_X86_ASM` and `USE_X64_ASM`. I don’t know what the perf impact would be.
