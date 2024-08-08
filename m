From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Thu, 08 Aug 2024 20:13:54 +0000
Message-ID: <333236.c2276578390@nixpkgs.nixlore.dev>
In-Reply-To: <333236@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#issuecomment-2276578390
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333236` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nixpkgs-manual

PS: Looks like the manual does not build on Darwin, or at least on the community builder, but this confirms `emptyFile`'s hash did not change.
