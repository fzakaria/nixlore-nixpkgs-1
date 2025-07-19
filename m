From: "Soliprem" <Soliprem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Sat, 19 Jul 2025 14:55:06 +0000
Message-ID: <425431.c3092393353@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3092393353
X-GitHub-Login: Soliprem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is going to be wrong and dumb (I never worked on any of this kind of thing, my nix experience is with writing modules), but can't we do something like:

```nix
  dependencies = [

    # Needed here for the NM namespace

    networkmanager
    networkmanager-openvpn
    proton-core
    proton-vpn-api-core
    proton-vpn-local-agent
    pycairo
    pygobject3
    pyxdg

  ];
```

Would it not be installed correctly as a plugin?
