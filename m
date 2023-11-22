From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: 0.2 -> 0.4
Date: Wed, 22 Nov 2023 14:59:12 +0000
Message-ID: <269199.c1822931775@nixpkgs.nixlore.dev>
In-Reply-To: <269199@nixpkgs.nixlore.dev>
References: <269199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269199#issuecomment-1822931775
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The answer to that is: I don't really know, and as to how broken.... well completely! :sweat_smile: 

The compiled bundle throws an error that's indecipherable:

![image](https://github.com/NixOS/nixpkgs/assets/668505/4aaadb16-da3e-4030-9ce1-d66a794461dd)

I've spent a few hours tinkering with the various phases in `mkYarnPackage` to try and make it work properly, but to no avail. I can't reproduce the failure if I build outside of the nix build process with the exact same sequence of commands that `mkYarnPackage` and `fetchYarnDeps` uses, so I'm at a bit of a loss (as are the upstream devs!)
