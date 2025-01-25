From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nodePackages` not searchable
Date: Sat, 25 Jan 2025 17:28:37 +0000
Message-ID: <376662.c2614039012@nixpkgs.nixlore.dev>
In-Reply-To: <376662@nixpkgs.nixlore.dev>
References: <376662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376662#issuecomment-2614039012
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I use the 3rd-party `nix-search` project: ~~https://github.com/diamondburned/nix-search~~

EDIT: checked my config, I'm actually using https://github.com/peterldowns/nix-search-cli which uses search.nixos.org underneath

```
$ nix-search prettier    
prettierd @ 0.25.3 : prettierd
prettier-d-slim @ 1.2.0 : prettier_d_slim
prettier-plugin-go-template @ 0.0.15-unstable-2023-07-26
nodePackages_latest.prettier @ 3.3.3
nodePackages.prettier @ 3.3.3
prettyping @ 1.0.1 : prettyping
nodePackages_latest.prettier-plugin-toml @ 2.0.1
nodePackages.prettier-plugin-toml @ 2.0.1
prettypst @ 2024-10-20 : prettypst
pretty-simple @ 4.1.2.0 : pretty-simple
haskellPackages.prettify @ 1.0
pretix @ 2024.11.0 : pretix-manage
pretalx @ 2024.3.1 : pretalx-manage
pretender @ 1.2.0 : pretender
pretendard @ 1.3.9
haskellPackages.pretty_1_1_3_6 @ 1.1.3.6
pretendard-jp @ 1.3.9
pretendard-std @ 1.3.9
pretendard-gov @ 1.3.9
pretix-banktool @ 1.1.0 : pretix-banktool
```

Though I believe `nodePackages` is for various reasons becoming implicitly deprecated
