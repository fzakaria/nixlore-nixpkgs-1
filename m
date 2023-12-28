From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pinentry: drop gtk2"
Date: Thu, 28 Dec 2023 22:22:08 +0000
Message-ID: <276143.r1798475942@nixpkgs.nixlore.dev>
In-Reply-To: <276143@nixpkgs.nixlore.dev>
References: <276143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276143#pullrequestreview-1798475942
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's worth noting that [the prior PR also silently broke the top-level attribute pkgs.pinentry-gtk2](https://github.com/NixOS/nixpkgs/pull/270266#issuecomment-1871546713). Unless gtk2 itself is removed from nixpkgs I don't see why this shouldn't continue to be available, and if it is a bottleneck for builds then a separate derivation could be provided as a middle-ground solution instead.

Reviewed-by: arcnmx <arcnmx@users.noreply.github.com>
