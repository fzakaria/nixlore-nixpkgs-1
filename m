From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Linux kernels 2024-01-29
Date: Mon, 29 Jan 2024 16:37:23 +0000
Message-ID: <284724.c1915096772@nixpkgs.nixlore.dev>
In-Reply-To: <284724@nixpkgs.nixlore.dev>
References: <284724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284724#issuecomment-1915096772
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next stable ZFS 2.1.x and 2.2.x will support it.  (https://github.com/openzfs/zfs/pull/15761, https://github.com/openzfs/zfs/pull/15748), so given that I'm inclined to wait a little bit.

I don't think we really need to do much(/any) testing — the chances any one tester would run into a showstopper bug are insignificant given how many people will already have been testing it as linux_latest etc.
