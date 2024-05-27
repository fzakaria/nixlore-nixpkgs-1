From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] srcOnly: reflink if possible and preserve attributes
Date: Mon, 27 May 2024 04:54:16 +0000
Message-ID: <314935.c2132640578@nixpkgs.nixlore.dev>
In-Reply-To: <314935@nixpkgs.nixlore.dev>
References: <314935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314935#issuecomment-2132640578
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem like the sort of change we would normally backport? It also seems weird to me to add the backport label to the original PR *after* it's been reviewed.
