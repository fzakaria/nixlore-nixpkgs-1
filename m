From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Sun, 16 Mar 2025 17:46:23 +0000
Message-ID: <388821.c2727561839@nixpkgs.nixlore.dev>
In-Reply-To: <388821@nixpkgs.nixlore.dev>
References: <388821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388821#issuecomment-2727561839
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on what is causing the service to report an error, but https://github.com/openzfs/zfs/issues/17153#issuecomment-2727182410 implies there's a kernel/userland mismatch, and there's a note on the zfs section of the nixos wiki about issues with kernel compatibility.

I'm concerned that the latter note is required — I'd have expected zfs releases to be blocked on kernel compatibility.
