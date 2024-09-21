From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: unify version for all platforms but Darwin
Date: Sat, 21 Sep 2024 20:38:21 +0000
Message-ID: <343245.c2365313224@nixpkgs.nixlore.dev>
In-Reply-To: <343245@nixpkgs.nixlore.dev>
References: <343245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343245#issuecomment-2365313224
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that’s good to know. Do you know what kind of schedule FreeBSD updates their LLVM version on? We would be bumping LLVM on unstable around November, so there’s still a little time to go. I would prefer to minimize the platform divergence going forward, but if you think it’s likely to cause issues for the FreeBSD source we could reconsider the approach.
