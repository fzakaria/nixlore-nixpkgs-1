From: "Kommynct" <Kommynct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: doasedit
Date: Sat, 24 Aug 2024 09:26:10 +0000
Message-ID: <334946.c2308258445@nixpkgs.nixlore.dev>
In-Reply-To: <334946@nixpkgs.nixlore.dev>
References: <334946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334946#issuecomment-2308258445
X-GitHub-Login: Kommynct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found a hacky workaround

`alias snv='doas nvim -u $HOME/.config/nvim/doasinit.vim'`

```
colorscheme lunaperche
source /home/$DOAS_USER/.config/nvim/modules/init.vimrc
source /home/$DOAS_USER/.config/nvim/modules/general.vimrc
source /home/$DOAS_USER/.config/nvim/modules/plugs.vimrc
source /home/$DOAS_USER/.config/nvim/modules/keys.vimrc
```
is my current config for working around this

My config is modular so it normally looks like this

```
colorscheme 256_noir
source ~/.config/nvim/modules/init.vimrc
source ~/.config/nvim/modules/general.vimrc
source ~/.config/nvim/modules/plugs.vimrc
source ~/.config/nvim/modules/keys.vimrc

```

Decent workaround, doesn't prevent the potential security issues from vim though, so, this should still be packaged.
