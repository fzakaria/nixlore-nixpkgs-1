From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-emacs-bindings: init at 2016-10-07
Date: Thu, 22 Aug 2024 18:19:47 +0000
Message-ID: <267414.c2305373866@nixpkgs.nixlore.dev>
In-Reply-To: <267414@nixpkgs.nixlore.dev>
References: <267414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267414#issuecomment-2305373866
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, here I filled data manually. I will also create a PR for that 404

```nix
  vim-emacs-bindings = buildVimPlugin {
    pname = "vim-emacs-bindings";
    version = "2016-10-07";
    src = fetchFromGitHub {
      owner = "kentarosasaki";
      repo = "vim-emacs-bindings";
      rev = "a8037ef1b0cc0eca9aca15d4e2cab6d462aa57ee";
      sha256 = "18bhcvs5vnrr394waz9mg2fdnrycsc2ng589s2jw892pap9zxq36";
    };
    meta.homepage = "https://github.com/kentarosasaki/vim-emacs-bindings/";
  };
```
