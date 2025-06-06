From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: restrict X-mount.subdir to real mounts
Date: Fri, 06 Jun 2025 07:03:40 +0000
Message-ID: <414405.c2948301223@nixpkgs.nixlore.dev>
In-Reply-To: <414405@nixpkgs.nixlore.dev>
References: <414405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414405#issuecomment-2948301223
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see there's a process to follow given the mass rebuilds

I've been getting a whirlwind tour of it recently for the 25.05 release, and maintaining packages like this one which require some patches that rebuild the world. 

We aggregate changes that can cause mass rebuilds into PRs like #412425 (this is what merges staging-next). Those PRs build until there's nothing to build, so generally we prefer commits in them that don't result in a mass rebuild halfway through. Staging just goes into the next cycle like that one.

(Of course, @vcunat and others actually run them, so let me know if I mangled that).
