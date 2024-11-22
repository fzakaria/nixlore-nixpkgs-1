From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: fix cursor issues
Date: Fri, 22 Nov 2024 15:36:42 +0000
Message-ID: <358010.c2494042697@nixpkgs.nixlore.dev>
In-Reply-To: <358010@nixpkgs.nixlore.dev>
References: <358010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358010#issuecomment-2494042697
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized I was on a relatively old unstable branch so it takes a little while to rebuild. First gonna test if my PC works on the newest unstable and then I can test out @Steinhagen's branch.

Note that this PR is based on master rather than unstable and there's usually a couple of days delay and a lot of things can happen in a few days (i.e. a staging-next merge).

(Handy Nixpkgs contributior trick: Unless there are conflicts, always base your branch on nixos-unstable. Even when targetting staging. This makes your PR *much* easier to work with in some cases like this one.)

> how do I set the `download-buffer-size` setting

The same way you configure any nix.conf setting: https://search.nixos.org/options?channel=unstable&show=nix.settings&from=0&size=50&sort=relevance&type=packages&query=nix.conf
