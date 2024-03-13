From: "traverseda" <traverseda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Wed, 13 Mar 2024 13:38:40 +0000
Message-ID: <273241.c1994428463@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-1994428463
X-GitHub-Login: traverseda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hate to ask, but I'm a bit new to nixos in general, I'm trying to test some software that depends on sysbox. Do we have any idea when this will bu added in?

I've tried enabling just it locally with

```nix
let 
  sysbox = builtins.getFlake "github:juliosueiras-nix/nixpkgs";
in
{
  sysbox.virtualisation.sysbox.enable = true;
#The rest of my config
}
```

in my configuration.nix, like I do for some home manager modules, but it doesn't seem to work for forks of nixpkgs like this.
