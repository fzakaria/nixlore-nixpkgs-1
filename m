From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Fri, 07 Mar 2025 04:14:08 +0000
Message-ID: <387705.c2705487685@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-2705487685
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, nothing is jumping out at me. I also just verified the tests are still working for incus (and lxd) containers on 24.11, meaning the core functionality should work. That doesn't exercise btrfs though, which I'll add a todo to add later.

This could be an incompatibility between other things in your config. You could try isolating things down to a simpler config to see if you can find something breaking it, but this should be working on 24.11.
