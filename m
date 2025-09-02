From: "Artoria2e5" <Artoria2e5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs-progs: (chattr) Failure to create swapfile in fs with compression off in subvolume
Date: Tue, 02 Sep 2025 06:08:17 +0000
Message-ID: <384047.c3243905768@nixpkgs.nixlore.dev>
In-Reply-To: <384047@nixpkgs.nixlore.dev>
References: <384047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384047#issuecomment-3243905768
X-GitHub-Login: Artoria2e5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compression none` has a different meaning than `compression ""`. It would directly translate to `m` though. Still I think this is a mistake of btrfs itself. The manual only says that it cannot coexist with c, not C.
