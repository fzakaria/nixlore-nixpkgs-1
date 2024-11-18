From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix cert ownership assert for string `SupplementaryGroups`
Date: Mon, 18 Nov 2024 14:55:43 +0000
Message-ID: <356064.c2483290818@nixpkgs.nixlore.dev>
In-Reply-To: <356064@nixpkgs.nixlore.dev>
References: <356064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356064#issuecomment-2483290818
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I think we're better off changing the systemd module to coerce single values to a list when that makes sense. Since that would make this bug impossible.  
And I wanted to keep this PR minimal as a quick-fix.
