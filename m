From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: fix programs not found error in scripts
Date: Wed, 02 Oct 2024 07:35:48 +0000
Message-ID: <345841.c2387814504@nixpkgs.nixlore.dev>
In-Reply-To: <345841@nixpkgs.nixlore.dev>
References: <345841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345841#issuecomment-2387814504
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to use `mkForce` here? Why can't we just add the necessary entries to the unit's path with the normal priority?

Using `mkForce` adds friction if people want to add additional things in their own config.
