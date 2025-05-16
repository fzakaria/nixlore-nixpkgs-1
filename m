From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgres-websockets: fix at run-time
Date: Fri, 16 May 2025 09:58:31 +0000
Message-ID: <407098.c2886253051@nixpkgs.nixlore.dev>
In-Reply-To: <407098@nixpkgs.nixlore.dev>
References: <407098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407098#issuecomment-2886253051
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went with the patch, because that will fail the build for us on update automatically. Had to apply another one to make it apply.

Also confirmed with the nixosTests that this still works and also fixes the `mode: r` bug. All good.
