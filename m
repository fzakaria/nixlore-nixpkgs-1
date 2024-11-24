From: "Murazaki" <Murazaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: black screen on nvidia with kernel 6.12
Date: Sun, 24 Nov 2024 02:11:00 +0000
Message-ID: <358262.c2495755398@nixpkgs.nixlore.dev>
In-Reply-To: <358262@nixpkgs.nixlore.dev>
References: <358262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358262#issuecomment-2495755398
X-GitHub-Login: Murazaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it by using 6.11

```nix
boot.kernelPackages = pkgs.linuxPackages_6_11;
```

```
❯ uname -r
6.11.9
```

Might be linked to this : 
https://forums.developer.nvidia.com/t/patch-for-565-57-01-linux-kernel-6-12/313260
