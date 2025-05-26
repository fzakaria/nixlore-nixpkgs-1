From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.14.9 -> 1.14.10
Date: Mon, 26 May 2025 16:56:13 +0000
Message-ID: <406795.c2910271344@nixpkgs.nixlore.dev>
In-Reply-To: <406795@nixpkgs.nixlore.dev>
References: <406795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406795#issuecomment-2910271344
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Running `nix build .#pkgs.linuxPackages_latest.evdi --rebuild` on a fresh clone of nixpkgs succeeds. It only fails when it builds as apart of my config. Wonder if there is a sandboxing issue. I'll report back if I find out the root cause.
