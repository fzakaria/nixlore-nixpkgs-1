From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spacecookie: 1.0.0.2 -> 1.0.0.3
Date: Sat, 03 May 2025 17:05:49 +0000
Message-ID: <403927.c2848715153@nixpkgs.nixlore.dev>
In-Reply-To: <403927@nixpkgs.nixlore.dev>
References: <403927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403927#issuecomment-2848715153
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the test-suite now fails randomly when the same package is built multiple times on the same machine. In my case this was the community-builder and it was building 4 packages at the same time initially (aarch64 + x86_64 x top-level + haskellPackages).

I assume the test then breaks because the test-suite is using a hardcoded port instead of selecting "something free"?

This would be something to solve upstream, nonetheless the status quo is an improvement compared to before.
