From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.neogit: broken on 24.05
Date: Fri, 14 Jun 2024 07:41:34 +0000
Message-ID: <318845.c2167431495@nixpkgs.nixlore.dev>
In-Reply-To: <318845@nixpkgs.nixlore.dev>
References: <318845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318845#issuecomment-2167431495
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really check right now. But according to the versions the problem should be unchanged.
On 24.05 neovim is at 0.9.5 and neogit tracks its master branch -> incompatible.
On master neovim is already on 0.10.0 and neogit master should therefore work..
