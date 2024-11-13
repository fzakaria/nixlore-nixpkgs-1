From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] ROS stuff: part 1
Date: Wed, 13 Nov 2024 18:17:24 +0000
Message-ID: <355629.c2474393321@nixpkgs.nixlore.dev>
In-Reply-To: <355629@nixpkgs.nixlore.dev>
References: <355629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355629#issuecomment-2474393321
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Are you planning on] coordinating with @lopsided98's https://github.com/lopsided98/nix-ros-overlay?

Yes. This PR is based on that overlay.

> Are you planning on adding `rosdep` keys for these upstream

I'm not familiar with ROS; I'm basing this off of that overlay and will have my roommate (who does use ROS) test this once it's done. If you've got any similar suggestions, they are very welcome!

I've taken a look at `rosdep` and it does seem reasonable to add keys for nixpkgs. The only potential issue I foresee is that you can't 'install' libraries with nix; I'll see if I can find a way around this.
