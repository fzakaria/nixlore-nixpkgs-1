From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.mkXfcederivation: Fix ofborg maintainer ping
Date: Sun, 03 Dec 2023 12:22:01 +0000
Message-ID: <270687.c1837464642@nixpkgs.nixlore.dev>
In-Reply-To: <270687@nixpkgs.nixlore.dev>
References: <270687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270687#issuecomment-1837464642
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate ofborg/src/maintainers.nix --arg changedattrsjson ./changedattrs.json --arg changedpathsjson ./changedpaths.json --eval` seems to work for me now, trying again.

`changedattrs.json`

```
[["xfce","xfce4-screenshooter"]]
```

`changedpaths.json`

```
["pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix"]
```

![](https://github.com/NixOS/nixpkgs/assets/20080233/ad869e99-16f2-4240-93af-8b8250189b8e)
