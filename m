From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: add ddc.vim and related plugins
Date: Sat, 24 Aug 2024 10:02:28 +0000
Message-ID: <293289.c2308296788@nixpkgs.nixlore.dev>
In-Reply-To: <293289@nixpkgs.nixlore.dev>
References: <293289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293289#issuecomment-2308296788
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks. Good to know. There is no clear stance on how to package the vim plugins. I would like to avoid patching as much as possible because it's bad practice (makes upstream debugging harder) but alternatives are not great for now.
I am thinking about having the neovim wrapper collect configurations from the plugins and autoadd it to its config ?!
You can read about this here https://github.com/NixOS/nixpkgs/issues/172538. 
Waiting for CI before merge
