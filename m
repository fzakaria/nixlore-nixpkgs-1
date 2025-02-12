From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Wed, 12 Feb 2025 15:56:26 +0000
Message-ID: <381224.c2654141622@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2654141622
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will have a closer look at this PR over the weekend.

For now I will leave this [counter proposal / proof of concept](https://gist.github.com/lukts30/cc207590324149229741f58ae112fedd) to build a NixOS based guest appliance.
POC only, as I only tested it against libguestfs-test-tool, libguestfs' installCheckPhase and virt-v2v. Most of /etc/ is also missing. Work by pretending to be an Arch Linux + pacman but everything get copied via `hostfiles`.
