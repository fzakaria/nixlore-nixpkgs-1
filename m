From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking: Update fqdnOrHostName logic to handle empty hostName
Date: Thu, 21 Nov 2024 16:26:37 +0000
Message-ID: <357647.c2491702744@nixpkgs.nixlore.dev>
In-Reply-To: <357647@nixpkgs.nixlore.dev>
References: <357647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357647#issuecomment-2491702744
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delegate the hostname into cloud-init or dhcp. Default behavior in srvos server profile:

https://github.com/nix-community/srvos/blob/be4533b50ac69cd871ab73d4101c47b397b8c143/nixos/server/default.nix#L57
