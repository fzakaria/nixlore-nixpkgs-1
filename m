From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 16 Feb 2025 16:01:18 +0000
Message-ID: <381224.c2661498464@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2661498464
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could not build this on x86_64 as the deb-closure.nix file currently only lists arm64 packages.

Whoops, I've pushed a fix.

As for producing an appliance in qcow2 format, can you point me to some documentation? I couldn't find any information in the manual pages.
