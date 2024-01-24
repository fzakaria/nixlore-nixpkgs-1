From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar missing dependency
Date: Wed, 24 Jan 2024 15:25:55 +0000
Message-ID: <283516.c1908357962@nixpkgs.nixlore.dev>
In-Reply-To: <283516@nixpkgs.nixlore.dev>
References: <283516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283516#issuecomment-1908357962
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Install thunar with nix

It is unclear to me how you are installing thunar, if you use the `programs.thunar.enable = true;` option I don't expect `xfconf` missing in run time:

https://github.com/NixOS/nixpkgs/blob/47a3f853b1950430a246fdebbbb7cfa8ca9d0921/nixos/modules/programs/thunar.nix#L42

And xfconf is also presented in build time:

https://github.com/NixOS/nixpkgs/blob/47a3f853b1950430a246fdebbbb7cfa8ca9d0921/pkgs/desktops/xfce/core/thunar/default.nix#L44

*(I think there is a relevant nixos-search issue [here](https://github.com/NixOS/nixos-search/issues?q=Installation+suggestion+of+service+packages+is+completely+wrong))*
