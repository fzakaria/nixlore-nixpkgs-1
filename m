From: "happenslol" <happenslol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: ZFS Event Daemon (zed) fails to start
Date: Tue, 13 May 2025 07:37:34 +0000
Message-ID: <406430.c2875385441@nixpkgs.nixlore.dev>
In-Reply-To: <406430@nixpkgs.nixlore.dev>
References: <406430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406430#issuecomment-2875385441
X-GitHub-Login: happenslol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [this merge request](https://github.com/openzfs/zfs/pull/17137), it shouldn't happen anymore to you because it was fixed in the 2.3.2 kernel module

Ah I see, so it was just an ABI incompatibility for a single version upgrade. That solves this issue then, thanks!
