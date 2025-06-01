From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Sun, 01 Jun 2025 03:32:06 +0000
Message-ID: <412777.c2926381369@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2926381369
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My avahi config is:

```nix
  services.avahi = {
    enable = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true;
    };

    # see https://nixos.wiki/wiki/Printing
    # see https://github.com/NixOS/nixpkgs/issues/118628
    nssmdns4 = true;
  };
```

If this is somehow giving me multiple mDNS bugs, then I think that is a nix bug?
