From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich login fails after update
Date: Sat, 16 Nov 2024 13:56:57 +0000
Message-ID: <356463.c2480578976@nixpkgs.nixlore.dev>
In-Reply-To: <356463@nixpkgs.nixlore.dev>
References: <356463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356463#issuecomment-2480578976
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[My temporary workaround](https://codeberg.org/Scrumplex/flake/commit/11e100da36cbff2c2b2861012f7bfda5a94905ca):

```nix
systemd.services."immich-server".path = [ pkgs.perl ];
```
