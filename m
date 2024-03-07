From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-repart: improve overridability of image builder
Date: Thu, 07 Mar 2024 20:15:58 +0000
Message-ID: <294096.c1984350098@nixpkgs.nixlore.dev>
In-Reply-To: <294096@nixpkgs.nixlore.dev>
References: <294096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294096#issuecomment-1984350098
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a great change! I've wanted this for stuff like EROFS compression options..

Could we change the `mkfsOptions` option type to be `types.attrsOf (types.listOf types.str)`? This would allow for merging of mkfs flags across different nixos modules for the same fstype.
