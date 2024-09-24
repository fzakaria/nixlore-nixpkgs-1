From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencc: use system rapidjson to fix gcc 14 error
Date: Tue, 24 Sep 2024 02:58:31 +0000
Message-ID: <344004.c2370012514@nixpkgs.nixlore.dev>
In-Reply-To: <344004@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004#issuecomment-2370012514
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:
> 
>     * goldendict-ng
> 
>     * kdePackages.fcitx5-chinese-addons
> 
>     * libsForQt5.fcitx5-chinese-addons

These failures presumably are caused by the failed nodejs: https://hydra.nixos.org/build/273514660.
