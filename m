From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Fri, 13 Dec 2024 22:12:11 +0000
Message-ID: <364378.c2542465035@nixpkgs.nixlore.dev>
In-Reply-To: <364378@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#issuecomment-2542465035
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gets broken for wrong lua versions. Not sure if that's true on master either way.
```
6 packages marked as broken and skipped:
lua52Packages.neotest lua53Packages.neotest lua54Packages.neotest lua54Packages.sqlite luajitPackages.neotest vimPlugins.one-nvim
```

If that's ok with you @GaetanLepage I will target staging and merge
