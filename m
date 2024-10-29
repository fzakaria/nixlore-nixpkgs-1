From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 13:08:05 +0000
Message-ID: <352029.c2444176796@nixpkgs.nixlore.dev>
In-Reply-To: <352029@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#issuecomment-2444176796
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while we're at it, I think `meta.mainProgram` line should be removed. wprsc and wprsd are also the main programs.(https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

Also the upstream provides a systemd service file `wprsd.service` which we can include.
