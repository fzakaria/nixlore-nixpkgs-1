From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Fri, 16 May 2025 12:56:42 +0000
Message-ID: <404323.c2886649084@nixpkgs.nixlore.dev>
In-Reply-To: <404323@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#issuecomment-2886649084
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll have a poke writing `udev-check-hook` that checks `/etc/udev` outputs in a `postInstall`
