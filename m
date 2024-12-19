From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: 2.4.7 -> 2.5.4
Date: Thu, 19 Dec 2024 23:39:17 +0000
Message-ID: <363684.c2555960758@nixpkgs.nixlore.dev>
In-Reply-To: <363684@nixpkgs.nixlore.dev>
References: <363684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363684#issuecomment-2555960758
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CI failed for several reasons. The nixpkgs-lib-tests failed because it could find the release.nix, and the other jobs failed because the operation was cancelled (in nixpkgs-manual-build I found the cancelled entry in the log, and I couldn't download the log from nixos-manual-build).

This was just bad luck with the commit on staging that was rebased onto, and not related to this PR

> Is there an update regarding this PR?

I was waiting for other reviews to come around, but as those haven't come and builds finished on Linux (and Darwin failures appear to be unrelated), I'll merge now. Thanks again!
