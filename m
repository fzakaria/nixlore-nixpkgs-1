From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lazydev-nvim: fix pname
Date: Wed, 19 Jun 2024 19:12:05 +0000
Message-ID: <320746.c2179336584@nixpkgs.nixlore.dev>
In-Reply-To: <320746@nixpkgs.nixlore.dev>
References: <320746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320746#issuecomment-2179336584
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't understand how it works...

in pkgs/applications/editors/vim/plugins/overrides.nix, add 
```
  lazydev-nvim = super.lazydev-nvim.overrideAttrs {

  doInstallCheck = true;
  vimCommandCheck = "LazyDev";
}
```
