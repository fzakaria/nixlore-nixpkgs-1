From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: move alias to aliases.nix
Date: Thu, 20 Jun 2024 14:30:01 +0000
Message-ID: <318474.r2130614739@nixpkgs.nixlore.dev>
In-Reply-To: <318474@nixpkgs.nixlore.dev>
References: <318474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318474#pullrequestreview-2130614739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `aliases.nix` actually used to store deprecation alias and deprecation notice? There are some special treatments for the attributes stored here (such as nixos-search, and the config flag to turn off alias).

https://github.com/NixOS/nixpkgs/blob/c5d75bb7f649b41bb4a59ccef454351db79cbab4/pkgs/top-level/aliases.nix#L7-L12

Perhaps a more sensible approach is to put it in all-packages.nix.
