From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: init at 2024-01-22
Date: Fri, 26 Jan 2024 02:25:58 +0000
Message-ID: <283651.c1911310494@nixpkgs.nixlore.dev>
In-Reply-To: <283651@nixpkgs.nixlore.dev>
References: <283651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283651#issuecomment-1911310494
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Minor nitpick: we drop leading `v` in versions.

Sure, will fix.

> Maybe a free build of cccl would be worth having as a standalone library?

I can try.

> Morbid curiousity: any idea how much RAM gcc build tried to take (if you noticed)?

My machine has 20 threads, it uses more than 30GB of RAM and was start using swap. With clang, it uses less than 20GB of RAM.
