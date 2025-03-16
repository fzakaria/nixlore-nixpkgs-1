From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Sun, 16 Mar 2025 18:15:35 +0000
Message-ID: <388821.c2727575216@nixpkgs.nixlore.dev>
In-Reply-To: <388821@nixpkgs.nixlore.dev>
References: <388821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388821#issuecomment-2727575216
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We accurately reflect the upstream kernel compatibility into our zfs packages and by default refuse to eval a config which tries to apply an invalid configuration. The NixOS user in that thread explicitly notes that without a reboot there will be a mismatch between the loaded module and userland. If this is still occurring after a reboot then it would be helpful to know. 

At this point though, I see no reason to downgrade, which would also have the downside of breaking compatibility with 6.13.

For further discussion I’d kindly ask to move to a new issue.
