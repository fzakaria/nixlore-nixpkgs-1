From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: `services.open-webui` for 24.05
Date: Sun, 04 Aug 2024 16:47:14 +0000
Message-ID: <332260.c2267602609@nixpkgs.nixlore.dev>
In-Reply-To: <332260@nixpkgs.nixlore.dev>
References: <332260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332260#issuecomment-2267602609
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current master is broken for `open-webui` (see https://github.com/NixOS/nixpkgs/pull/331504#issuecomment-2265003770). However, I don’t think that should be a problem while backporting `open-webui` to `24.05`, as [asgiref is still on 3.7.2 there](https://github.com/NixOS/nixpkgs/blob/bda052c9d934a49b30274b140dcd500624687f7d/pkgs/development/python-modules/asgiref/default.nix#L13).
