From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgnome-games-support: support cross compilation
Date: Tue, 14 Nov 2023 22:22:37 +0000
Message-ID: <267373.c1811481261@nixpkgs.nixlore.dev>
In-Reply-To: <267373@nixpkgs.nixlore.dev>
References: <267373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267373#issuecomment-1811481261
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin grep nixpkgs for "TODO: the vala setuphook should look for vala filess in targetOffset instead of hostOffset". i never dug into this, but if those comments are true then it might explain this (speculating: native compilation was getting the package via `vala`, unsupported for cross; this patch causes the package to instead be located via `gobject-introspection`, which better handles the cross compilation case?).


I see, blame shows that I added those lines and said I was going to do it in a separate PR https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961923690
