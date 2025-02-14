From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Creating new containers/vms blocked by apparmor
Date: Fri, 14 Feb 2025 12:40:31 +0000
Message-ID: <350012.c2659238611@nixpkgs.nixlore.dev>
In-Reply-To: <350012@nixpkgs.nixlore.dev>
References: <350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350012#issuecomment-2659238611
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AppArmor is off by default on NixOS. When I investigated using it a long time ago, it seemed far from functional. Somebody will need to put in the effort to work through the problems, but that clearly hasn’t happened.

I don’t know AppArmor well enough at this point to even know what’s necessary. I’d be happy to review changes necessary to make this work if you can figure out the issues. Tests for this functionality should be in a nixos test to ensure it keeps working moving forward.
