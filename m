From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: unify version for all platforms but Darwin
Date: Sun, 22 Sep 2024 01:16:36 +0000
Message-ID: <343245.c2365399809@nixpkgs.nixlore.dev>
In-Reply-To: <343245@nixpkgs.nixlore.dev>
References: <343245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343245#issuecomment-2365399809
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that’s great to hear :) We’re treating this as an experiment for now, on the grounds that past LLVM bumps have been painful for Darwin – not because of anything OS‐specific, just because it’s the platform that relies on LLVM – so we might as well do them more often and get the schedules in sync across the platforms. But if it doesn’t work out for whatever reason we can roll back to more fragmentation if necessary, and it’d be good to hear about whatever work ends up needing to be done to keep FreeBSD building on our latest version.
