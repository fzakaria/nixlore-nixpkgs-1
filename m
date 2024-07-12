From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] epson-escpr2: 1.2.11 -> 1.2.12
Date: Fri, 12 Jul 2024 15:51:58 +0000
Message-ID: <326589.c2225870178@nixpkgs.nixlore.dev>
In-Reply-To: <326589@nixpkgs.nixlore.dev>
References: <326589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326589#issuecomment-2225870178
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2024-07-12T15:50:30.8259304Z Checking paths: pkgs/os-specific/bsd
2024-07-12T15:50:30.9495073Z Checking paths: pkgs/build-support/php
2024-07-12T15:50:30.9827766Z Checking paths: pkgs/development/cuda-modules pkgs/test/cuda pkgs/top-level/cuda-packages.nix 
2024-07-12T15:50:31.1261265Z Checking paths: nixos/modules/services/cluster/k3s nixos/tests/k3s pkgs/applications/networking/cluster/k3s 
2024-07-12T15:50:31.1796862Z Checking paths: maintainers/maintainer-list.nix maintainers/team-list.nix 
2024-07-12T15:50:32.3205021Z maintainers/maintainer-list.nix: not formatted
2024-07-12T15:50:32.3428623Z Error: nixfmt failed.
```

not sure why it complains on that in my pr, havent touched those :(

Also not quite sure what exactly the cherry-pick check is complaining about, as the resulting diff locks the same, it would be very appreciated if someone could give me insights, so that i can prevent that in the future/fix it.
