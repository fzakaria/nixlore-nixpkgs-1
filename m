From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] open-webui: init at 0.2.4
Date: Mon, 05 Aug 2024 16:03:52 +0000
Message-ID: <332412.c2269418020@nixpkgs.nixlore.dev>
In-Reply-To: <332412@nixpkgs.nixlore.dev>
References: <332412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332412#issuecomment-2269418020
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Current master is broken for `open-webui` (see [#331504 (comment)](https://github.com/NixOS/nixpkgs/pull/331504#issuecomment-2265003770)). However, I don’t think that should be a problem while backporting `open-webui` to `24.05`, as [asgiref is still on 3.7.2 there](https://github.com/NixOS/nixpkgs/blob/bda052c9d934a49b30274b140dcd500624687f7d/pkgs/development/python-modules/asgiref/default.nix#L13). -- @shivaraj-bh ([#332260 (comment)](https://github.com/NixOS/nixpkgs/issues/332260#issuecomment-2267602609))
> 
> Add a comment to the asgiref package about this?

I don’t think I am allowed to do that on backport PR’s unless it already exists on `master`. See: https://github.com/NixOS/nixpkgs/blob/23b5d25186b40889508f7690e08b056c028c2118/CONTRIBUTING.md?plain=1#L295
