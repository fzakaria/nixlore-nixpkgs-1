From: "Talleyrand-34" <Talleyrand-34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Off-grid nixpkgs feature
Date: Mon, 01 Apr 2024 12:04:04 +0000
Message-ID: <300669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300669
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This would issue would be a discussion/feature request.

Right now,as far as I am concerned, you cannot use nixpkgs to update an offgrip nixos system because it depends on internet.

I think this is a problem for off-grid systems because there is no easy way to update. On the other hand there is creating an ISO for installing where you can go around this.

The feature would be something like "nixos-prefetch" that gets all the downloadable things needed for a configuration/flake.

On the target machine you specify this route as cache and you can update without internet. 


### Posible solutions

1. Create a new off-grid nixpkgs where urls are transformed into paths to the packages
2. On the target machine you specify to use that nixpkgs and the rebuild should not fail.
----
1. Download all packages 
2. On the target machine place the packages on cache.nixos.org


## Technical details
I am not an expert on nixos, I don't know the viability of this options. This issue is mainly to open discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300669
