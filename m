From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neogit: broken on 24.05
Date: Fri, 14 Jun 2024 07:45:09 +0000
Message-ID: <318845.c2167437379@nixpkgs.nixlore.dev>
In-Reply-To: <318845@nixpkgs.nixlore.dev>
References: <318845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318845#issuecomment-2167437379
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I thought for a moment that the issue was on master.
For me, this is a more general issue. Neovim is 0.9.5 on nixos-24.05 and is not planned to be updated to 0.10.0.
So, plugin updates should not be backported to the stable channel. Actually, I don't think that they are.

If plugins are indeed frozen on 24.05, why not manually downgrade `vimPlugins.neogit` manually on 24.05 to ensure compatibility with nvim 0.9.5 ?
