From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling: drop
Date: Sat, 10 May 2025 08:12:19 +0000
Message-ID: <405727.c2868622309@nixpkgs.nixlore.dev>
In-Reply-To: <405727@nixpkgs.nixlore.dev>
References: <405727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405727#issuecomment-2868622309
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little bit worried about that 1-10 on Linux; have I missed something, or is this just what happens when a module and its tests are dropped? I'm used to seeing 0s for all platforms when dropping packages.

I suppose this is due to `nixos-install-tools` and `tests.nixos-functions.nixos-test`. which I've never had in my PRs.
This seems normal when reviewing open PRs 🤷
