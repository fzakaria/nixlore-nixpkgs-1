From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk-cli: init at 1.22.15
Date: Mon, 17 Mar 2025 21:36:57 +0000
Message-ID: <390265.c2730987243@nixpkgs.nixlore.dev>
In-Reply-To: <390265@nixpkgs.nixlore.dev>
References: <390265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390265#issuecomment-2730987243
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The launcher is a bash script that downloads the appropriate Trunk CLI version and runs it.
> 
> Trunk CLI downloaded by launcher can not be run on NixOS. So I added this package for NixOS specifically. The launcher is recommended officially if it's available.

My opinion is we should drop the launcher in favor of this.
