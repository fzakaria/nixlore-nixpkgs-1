From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Sun, 22 Dec 2024 14:42:07 +0000
Message-ID: <365890.c2558478869@nixpkgs.nixlore.dev>
In-Reply-To: <365890@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#issuecomment-2558478869
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to current master and pushed the aforementioned patch here, which enables `xl` to search for system `PATH` instead of just deleting the checking procedures. I'll try reaching the maintainer at the Xen Project side to see if we can upstream the fix.
