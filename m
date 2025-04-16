From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: fix darwin build by allowing local networking in the sandbox
Date: Wed, 16 Apr 2025 15:25:06 +0000
Message-ID: <399240.c2809940746@nixpkgs.nixlore.dev>
In-Reply-To: <399240@nixpkgs.nixlore.dev>
References: <399240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399240#issuecomment-2809940746
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing `knot-resolver` broken on master already due to `Reason: tried: '/usr/local/lib/libjemalloc.2.dylib' (no such file), '/usr/lib/libjemalloc.2.dylib' (no such file, not in dyld cache)`
