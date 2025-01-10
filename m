From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Fri, 10 Jan 2025 17:00:33 +0000
Message-ID: <372216.c2583270331@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2583270331
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I just needed to increase the disk size appropriately and delete `nixos.qcow2`.
I'm not really sure it makes sense to spend more time on this if no one else is facing this issue though, and I can't really repro it easily, so I'll close it for now as reverting works for me.
