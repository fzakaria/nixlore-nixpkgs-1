From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: Gnome Session Crash
Date: Sun, 07 Jan 2024 13:14:19 +0000
Message-ID: <273148.c1880057009@nixpkgs.nixlore.dev>
In-Reply-To: <273148@nixpkgs.nixlore.dev>
References: <273148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273148#issuecomment-1880057009
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue that was due to my cursor set (`phinger-cursors{-light}`) not having all required cursor variants. Got rid of it by symlinking all variants that adwaita-cursors has for my cursor set as well, see [here in my dotfiles](https://github.com/futile/nixos-config/blob/f9151f608f1288bb8f73bcc2458d3c65dbbeefa1/custom-packages/phinger-cursors-extended.nix) (also includes the error message that showed up in journalctl when crashing). Just leaving this here for others that run into a similar problem :)
