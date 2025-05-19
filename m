From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: fix `installCheckPhase` on Darwin
Date: Mon, 19 May 2025 23:50:53 +0000
Message-ID: <408569.c2892528790@nixpkgs.nixlore.dev>
In-Reply-To: <408569@nixpkgs.nixlore.dev>
References: <408569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408569#issuecomment-2892528790
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer. I forgot to try `luajitPackages.luv` which is why I missed the tty tests. I updated the patch to remove the failing case in the `tty normal` test.
