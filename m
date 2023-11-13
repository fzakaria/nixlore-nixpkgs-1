From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: change targetPlatform to hostPlatform
Date: Mon, 13 Nov 2023 22:54:44 +0000
Message-ID: <267291.c1809264115@nixpkgs.nixlore.dev>
In-Reply-To: <267291@nixpkgs.nixlore.dev>
References: <267291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267291#issuecomment-1809264115
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the commit from #267291 got pulled into this PR.

The reason for the eval change is the `isCross` check is broken. DXVK was building using nixpkgs’s support for cross-compilation rather than upstream’s cross file. Instead of fixing the check, I opened #267322 to drop it completely.
