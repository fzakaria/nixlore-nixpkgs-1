From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Mon, 31 Mar 2025 07:02:05 +0000
Message-ID: <347353.c2765307944@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-2765307944
X-GitHub-Login: saserr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jvanbruegge I think you can add `export PRISMA_CLIENT_ENGINE_TYPE='binary'` in the preBuild phase and probably the linkwarden wrapper to fix the crash and that should also remove the need for prisma to be pinned. See https://www.prisma.io/docs/orm/more/under-the-hood/engines#configuring-the-query-engine
