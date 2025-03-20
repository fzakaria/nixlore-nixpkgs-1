From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 20 Mar 2025 17:58:11 +0000
Message-ID: <365057.c2741260233@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2741260233
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that a PR being huge and complex and having limited available qualified reviewer time are the opposite of reasons to rush a PR…

I still intend to try and find the time to review this over the weekend. However, I continue to think it would be best for everyone to split it up into stages as I previously recommended, since this is still only part of the picture as it is. Landing in 25.05 or not shouldn’t matter for follow‐up work, since these are purely read‐only properties that wouldn’t be exposed interfaces for platform specification or lead to the deprecation of the existing `useLLVM` etc. until they can be properly wired up to the bootstrap as discussed.
