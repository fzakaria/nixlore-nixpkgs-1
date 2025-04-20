From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Sun, 20 Apr 2025 18:05:17 +0000
Message-ID: <398813.c2817277491@nixpkgs.nixlore.dev>
In-Reply-To: <398813@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#issuecomment-2817277491
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 4.99 version of the Geph core is almost identical to geph5, but the CLI and GUI remain unchanged. At the same time, the 4.99 version can still connect to the server properly and seems to remain usable for a while.

This is not a reason to keep the old version. For most updates this is true.

> After upgrading to Geph 5, the previous configuration files and commands are not compatible. For users who created systemd service files for Geph 4, a direct upgrade may cause issues.

Then please add an item to the changelog and don't backport this update to release channel.

> Additionally, perhaps because I am not very familiar with how Nix works, I am not sure whether Nix can properly upgrade Geph from 4.99.16 to 0.2.55.

This is not a problem. In fact, there is no "upgrade" in Nix. It just builds a different system with different packages.

So no worry, just update the geph package.
