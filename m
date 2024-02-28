From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild build-vm don't boot because of PR 236656
Date: Wed, 28 Feb 2024 21:22:24 +0000
Message-ID: <292156.c1969942777@nixpkgs.nixlore.dev>
In-Reply-To: <292156@nixpkgs.nixlore.dev>
References: <292156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292156#issuecomment-1969942777
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I needed to remove nixos.qcow2 in the current working directory. Old images break the new code.
