From: "laxect" <laxect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 04:17:51 +0000
Message-ID: <280826.c1891276974@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1891276974
X-GitHub-Login: laxect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be solved by

```nix
    environment.systemPackages = with pkgs; [
      # fix pcscd
      pcscliteWithPolkit.out
    ];

```
