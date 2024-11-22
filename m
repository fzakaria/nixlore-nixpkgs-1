From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix cursor issues
Date: Fri, 22 Nov 2024 08:43:14 +0000
Message-ID: <358010.c2493201156@nixpkgs.nixlore.dev>
In-Reply-To: <358010@nixpkgs.nixlore.dev>
References: <358010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358010#issuecomment-2493201156
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
>     heroicfix.url = "github:Steinhagen/nixpkgs/heroic-xorg-mouse-fix";

I'd recommend replacing the nixpkgs input entirely. You should never mix multiple nixpkgs revisions in a single derivation.
