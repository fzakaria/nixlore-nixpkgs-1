From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchCargoVendor: inherit pname+version
Date: Fri, 30 May 2025 10:39:43 +0000
Message-ID: <412224.c2921978074@nixpkgs.nixlore.dev>
In-Reply-To: <412224@nixpkgs.nixlore.dev>
References: <412224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412224#issuecomment-2921978074
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor `useFetchCargoVendor = true` is already the default, even in 25.05
We've decided to keep the `useFetchCargoVendor = true` occurrences around until 24.11 goes out of support (for backporting reasons).
After that, we may do a treewide both in 25.05 and master that removes the usages.

(The old fetcher has been deleted, so it is not possible to use it anymore)
