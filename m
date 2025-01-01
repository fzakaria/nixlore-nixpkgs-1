From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kmonad: make sure new config is used after nixos-rebuild switch
Date: Wed, 01 Jan 2025 07:51:52 +0000
Message-ID: <369853.c2566894718@nixpkgs.nixlore.dev>
In-Reply-To: <369853@nixpkgs.nixlore.dev>
References: <369853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369853#issuecomment-2566894718
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not immediately obvious why this fixes the issue, could you elaborate a bit in the comment?

I have noticed that often my keyboard doesn't work when I switch config after modifying the kmonad config, so presumably this addresses that?

Are path units treated specially by s-t-c?
