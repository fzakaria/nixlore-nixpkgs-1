From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.14.0 -> 0.15.1
Date: Thu, 07 Mar 2024 13:14:05 +0000
Message-ID: <293881.c1983481147@nixpkgs.nixlore.dev>
In-Reply-To: <293881@nixpkgs.nixlore.dev>
References: <293881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293881#issuecomment-1983481147
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped, but this is still blocked in requiring rust 1.76 which doesn't exist in nixpkgs yet.

```
error: package `jj-cli v0.15.1 (/build/source/cli)` cannot be built because it requires rustc 1.76 or newer, while the currently active rustc version is 1.75.0
```
