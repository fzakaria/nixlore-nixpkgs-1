From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.fwupd: not updating from GNOME Software
Date: Wed, 23 Apr 2025 08:09:43 +0000
Message-ID: <401053.c2823430767@nixpkgs.nixlore.dev>
In-Reply-To: <401053@nixpkgs.nixlore.dev>
References: <401053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401053#issuecomment-2823430767
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the update work with fwupdmgr or fwupdtool on the command line? (The former talks to the fwupd daemon, the latter needs root but doesn't require the daemon)
