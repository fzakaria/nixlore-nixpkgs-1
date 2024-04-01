From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeClosure: add `paths` pre-instantiation filtering and sorting
Date: Mon, 01 Apr 2024 21:38:44 +0000
Message-ID: <300722.c2030606017@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722#issuecomment-2030606017
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527165574 about manual string interpolation, the paths will eventually go through string interpolation before

I guess the question I rather wanted to ask is (I'm not particularly familiar with lazy languages, this is probably very basic): does `sort` limit parallelism in any way? The worst case I imagine is when builds are scheduled e.g. two at a time and have to complete before `sort` decides which elements to compare next
