From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 05 Apr 2025 02:51:51 +0000
Message-ID: <338480.c2780158215@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2780158215
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kr-nn, if you want to provision multiple system instances of Syncthing for multiple users, then you can use containers for that (here is an [example] from my config files).

[example]: https://github.com/lopter/clan-destiny/blob/6e7d33644f0410183c9c1f44539520cf9646fc25/library/nix/nixosModules/syncthing.nix#L119-L213
