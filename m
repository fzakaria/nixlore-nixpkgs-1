From: "SimmyD" <SimmyD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: barman: file errors
Date: Sat, 05 Jul 2025 08:24:54 +0000
Message-ID: <422635.c3038499618@nixpkgs.nixlore.dev>
In-Reply-To: <422635@nixpkgs.nixlore.dev>
References: <422635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422635#issuecomment-3038499618
X-GitHub-Login: SimmyD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at it.

How would i do that?  I am a rather new Nix user sorry.

All i have done is add the barman package to my system packages.

```
  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    tmux
    barman
    git
    postgresql_15
  ];
