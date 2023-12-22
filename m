From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Golang docs: remove "-s" and "-w" from the ldflags example
Date: Fri, 22 Dec 2023 05:25:03 +0000
Message-ID: <274503.c1867256139@nixpkgs.nixlore.dev>
In-Reply-To: <274503@nixpkgs.nixlore.dev>
References: <274503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274503#issuecomment-1867256139
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone bother checking the size difference on darwin?

IIRC the fixup strip wasn't consistent across darwin/linux so binaries on darwin had extra bloat unless we used the golang strip.
