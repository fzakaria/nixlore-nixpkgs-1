From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd_fonts.symbols_only: Font is not installed
Date: Fri, 09 May 2025 16:01:03 +0000
Message-ID: <405476.c2867093739@nixpkgs.nixlore.dev>
In-Reply-To: <405476@nixpkgs.nixlore.dev>
References: <405476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405476#issuecomment-2867093739
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yet this worked perfectly before...

```nix
    environment.systemPackages = with pkgs; [
      (nerdfonts.override { fonts = [ "NerdFontsSymbolsOnly" ]; })
      noto-fonts
    ];
```

Also noto fonts works perfectly. If one font works perfectly and the next one doesn't I would call that a bug.
