From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Thu, 24 Apr 2025 03:08:32 +0000
Message-ID: <400458.c2826173797@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2826173797
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `check-pkg-config`, `gp2c` and `poppler_data`. The only diffs remaining are related to:
- [x] `lib.teams.stridtech`;
- [x] The custom kernels, which I'm not sure the kernel team maintains or not;
- [x] `wacom-surface`, which I'm not sure if the freedesktop team maintains or not;
- [x] The additions to the KDE team;
- [x] The additions to the LLVM team.
