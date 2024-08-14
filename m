From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Wed, 14 Aug 2024 01:24:47 +0000
Message-ID: <334495.c2287655807@nixpkgs.nixlore.dev>
In-Reply-To: <334495@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#issuecomment-2287655807
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s a NixOS module too, and `lsh` is part of the release sets. It was removed before in https://github.com/NixOS/nixpkgs/commit/73f4c2bdf89ca02d70e614631531af307d056fef and https://github.com/NixOS/nixpkgs/commit/8329066d5e9bb2888c4a194605d11ef09534aaf2, and then re‐added in the https://github.com/NixOS/nixpkgs/pull/18083 staging cycle, I guess because a fix got it building on newer GCCs. Don’t know if anyone is going to care if it’s removed now, but nobody should be using an SSH daemon from 2007, so if you handle the remaining references I’m personally in favour.

I should disclaim that there seem to be upstream commits from this year so it’s not like the project is entirely dead, but I don’t know why they wouldn’t be cutting releases. Their homepage still says they follow the Linux kernel versioning scheme that the kernel hasn’t used in a very long time…
