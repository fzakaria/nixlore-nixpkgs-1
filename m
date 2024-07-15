From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] myrescue: add myrescue-bitmap2ppm, myrescue-stat
Date: Mon, 15 Jul 2024 08:19:34 +0000
Message-ID: <323193.c2227941152@nixpkgs.nixlore.dev>
In-Reply-To: <323193@nixpkgs.nixlore.dev>
References: <323193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323193#issuecomment-2227941152
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I'm wrong, but isn't [TestDisk](https://www.cgsecurity.org/wiki/TestDisk) better in every way?

I dont know TestDisk but it looks like it'd mainly operate on file systems.

myrescue is only used for copying as many blocks as possible.
Recreating broken files needs to be done by a different tool (like testdisk)
