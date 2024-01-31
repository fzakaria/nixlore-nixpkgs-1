From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandorgue: 3.11.0 -> 3.14.0
Date: Wed, 31 Jan 2024 20:38:19 +0000
Message-ID: <285095.r1854790637@nixpkgs.nixlore.dev>
In-Reply-To: <285095@nixpkgs.nixlore.dev>
References: <285095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285095#pullrequestreview-1854790637
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your work!

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

Result of `nixpkgs-review pr 285095` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- grandorgue

##### Comments

LGTM :)

While you're at it, can you please add `meta.mainProgram = "GrandOrgue"`? Would be great not to have to make another PR just for that.
