From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix mount regression
Date: Wed, 14 May 2025 16:00:28 +0000
Message-ID: <405952.c2880773869@nixpkgs.nixlore.dev>
In-Reply-To: <405952@nixpkgs.nixlore.dev>
References: <405952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405952#issuecomment-2880773869
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just ran into this issue while updating my servers. Is there a workaround while waiting for this PR to be merged?
> 
> Thanks!

The only way would be to apply the patch yourself. The `--prefer-bundled-bin` flag does not work, see #406570
