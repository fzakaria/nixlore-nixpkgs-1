From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriden default shortcuts may stop working after relogin
Date: Sun, 21 Apr 2024 09:08:07 +0000
Message-ID: <305119.c2067970575@nixpkgs.nixlore.dev>
In-Reply-To: <305119@nixpkgs.nixlore.dev>
References: <305119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305119#issuecomment-2067970575
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing 
```nix
systemd.user.services.nixos-rebuild-sycoca.enable = false;
```

~~Resolves the issue for me~~ Update: the behavior of shortcut resets is not consistent for me, the shortcuts still might be reset on reboot
