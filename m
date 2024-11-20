From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: 3510 -> 0-unstable-2025-01-02
Date: Wed, 20 Nov 2024 22:19:49 +0000
Message-ID: <357496.c2489652894@nixpkgs.nixlore.dev>
In-Reply-To: <357496@nixpkgs.nixlore.dev>
References: <357496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357496#issuecomment-2489652894
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver I don't think so, not in its current state at least.  The script would need to fetch the rev count (`git rev-list --count ${src.rev}`) to be in line with upstream builds.

This should be fairly doable with a custom script though, ~I would take a stab at it in a separate PR~ I added the script.
