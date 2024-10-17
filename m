From: "sjmonson" <sjmonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] system76-power & system76-scheduler: pkgs.linuxPackages -> pkgs
Date: Thu, 17 Oct 2024 13:22:30 +0000
Message-ID: <342921.c2419537781@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921#issuecomment-2419537781
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> system76-power is failing to build, but that predates this change, so let's go ahead.

Yeah that was my bad. I pulled the alias changes out of my stash and forgot they predate moving the packages to `pkgs/by-name`.

> Would you mind squashing the aliases for each package into the commits that move the attributes? It's nice if there isn't an in between state where the alias isn't there.

Done
