From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xdg: `xdg.autostart.enable = false` has no effect
Date: Sun, 25 May 2025 21:42:30 +0000
Message-ID: <380166.c2908101043@nixpkgs.nixlore.dev>
In-Reply-To: <380166@nixpkgs.nixlore.dev>
References: <380166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380166#issuecomment-2908101043
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record an unsatisfying but I think working workaround is:

```nix
environment.extraSetup = "rm -r $out/etc/xdg/autostart";
```
