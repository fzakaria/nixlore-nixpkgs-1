From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome missing 'gnome-backgrounds' attribute, won't rebuild
Date: Sat, 19 Oct 2024 10:14:33 +0000
Message-ID: <344987.c2423741688@nixpkgs.nixlore.dev>
In-Reply-To: <344987@nixpkgs.nixlore.dev>
References: <344987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344987#issuecomment-2423741688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned above, on 24.05 you need

```nix
environment.gnome.excludePackages = [ pkgs.gnome.gnome-backgrounds ];
```

on 24.11 or later it was moved:

```
environment.gnome.excludePackages = [ pkgs.gnome-backgrounds ];
```
