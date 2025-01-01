From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pigg
Date: Wed, 01 Jan 2025 12:00:46 +0000
Message-ID: <332740.c2566978366@nixpkgs.nixlore.dev>
In-Reply-To: <332740@nixpkgs.nixlore.dev>
References: <332740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332740#issuecomment-2566978366
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cloned @henrispriet’s repo.
strace gives:
`openat(AT_FDCWD, "/nix/store/dfrvbpvzk5ybsdxdqbfz1mvr8cm16a8l-pigg-0.3.4/bin/piglet.info", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = -1 EROFS (Read-only file system)`
