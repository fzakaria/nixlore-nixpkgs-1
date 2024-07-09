From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: allow importing module without activation
Date: Tue, 09 Jul 2024 17:10:43 +0000
Message-ID: <267764.c2218254566@nixpkgs.nixlore.dev>
In-Reply-To: <267764@nixpkgs.nixlore.dev>
References: <267764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267764#issuecomment-2218254566
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no change in the default behaviour of importing the module. This change just gives you the option to not activate the module by setting enable to false. I don't think it needs an entry in the release notes.
