From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] incus: 0.2 -> 0.4, fix missing deps
Date: Fri, 26 Jan 2024 12:32:22 +0000
Message-ID: <283269.c1912000120@nixpkgs.nixlore.dev>
In-Reply-To: <283269@nixpkgs.nixlore.dev>
References: <283269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283269#issuecomment-1912000120
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build incus-unwrapped incus-unwrapped.passthru.tests incus.passthru.tests lxc lxc.passthru.tests lxcfs lxcfs.passthru.tests
