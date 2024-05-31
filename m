From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.7.6 -> 2.8.4
Date: Fri, 31 May 2024 18:30:24 +0000
Message-ID: <316076.rc1622812831@nixpkgs.nixlore.dev>
In-Reply-To: <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
References: <316076@nixpkgs.nixlore.dev> <316076.patch.ba913eda2df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316076#discussion_r1622812831
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix

I would prefer it if you could drop the `nixfmt-rfc-style` altogether.
It adds a lot of noise, the formatter is technically still not stable.
Please just wait for the treewide change.
