From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update
Date: Wed, 18 Oct 2023 12:45:41 +0000
Message-ID: <261262.c1768377465@nixpkgs.nixlore.dev>
In-Reply-To: <261262@nixpkgs.nixlore.dev>
References: <261262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261262#issuecomment-1768377465
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @wegank could you please try to build `vimPlugins.sniprun` from this PR branch on aarch64-darwin ? The ofborg runner seems completely overwhelmed those past few days...
> 
> ```shell
> $ nix-build -A vimPlugins.sniprun
> /nix/store/7qg9y4ck913ygxvdlaassx4kqzgnrllc-vimplugin-sniprun-1.3.7
> ```

Thanks !

I guess we can merge now. @figsoda, do you have any more requests ?
