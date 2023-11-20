From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Mon, 20 Nov 2023 17:27:36 +0000
Message-ID: <268715.c1819507640@nixpkgs.nixlore.dev>
In-Reply-To: <268715@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#issuecomment-1819507640
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/blob/e89c150f61958b693d3da1a1ff6845f59acc1b83/nixos/tests/chromium.nix#L251-L254 has some logic that could somewhat easily be extended.

I still fear that hardware acceleration in our qemu VMs behave differently, but we will see I guess /shrug
