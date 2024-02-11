From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.12 -> 1.9.13
Date: Sun, 11 Feb 2024 18:46:52 +0000
Message-ID: <287512.c1937835857@nixpkgs.nixlore.dev>
In-Reply-To: <287512@nixpkgs.nixlore.dev>
References: <287512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287512#issuecomment-1937835857
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit that option doesn't enable the lvfs-testing remote, it's used for providing fake real updates to fake devices to test fwupd works. I'm not sure what migration path would even make sense to provide...

See the further up comment by @r-vdp for how to enable additional remotes including the remote that contained early Framework 13 updates.
