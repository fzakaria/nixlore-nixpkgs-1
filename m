From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: 24.2 -> 25.1.3
Date: Sun, 13 Jul 2025 23:11:26 +0000
Message-ID: <421561.c3067372598@nixpkgs.nixlore.dev>
In-Reply-To: <421561@nixpkgs.nixlore.dev>
References: <421561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421561#issuecomment-3067372598
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[cloudinit.log](https://github.com/user-attachments/files/21206782/cloudinit.log)
Tested on PVE

Took me way too long to realize building the PVE image is failing on my machines because O_DIRECT support hasn't landed on ZFS yet -_-
