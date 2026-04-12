From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: restarting nftables.service destroys rules created by other services
Date: Sun, 12 Apr 2026 15:45:46 +0000
Message-ID: <286584.c4231845760@nixpkgs.nixlore.dev>
In-Reply-To: <286584@nixpkgs.nixlore.dev>
References: <286584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286584#issuecomment-4231845760
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is resolved with the default being changed. If your stateVersion is lower, just set the option explicitly.
