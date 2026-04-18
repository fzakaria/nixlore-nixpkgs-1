From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: Backport warning fix
Date: Sat, 18 Apr 2026 21:10:05 +0000
Message-ID: <370801.c4274569713@nixpkgs.nixlore.dev>
In-Reply-To: <370801@nixpkgs.nixlore.dev>
References: <370801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370801#issuecomment-4274569713
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary as the current packaged version (4.15.0) already has the fix:

https://gitlab.onelab.info/gmsh/gmsh/-/commits/gmsh_4_15_0/contrib/metis/GKlib/string.c
