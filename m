From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Mon, 14 Apr 2025 11:51:26 +0000
Message-ID: <389737.c2801454915@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2801454915
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little bit delayed I randomly figured out why the *passAsFiles* didn't work, and once again I'm sorry for the extraneous pushes (both for you as the reviewer as well as the testing infrastructure which is building zitadel for the sixth time or so I guess).

*/nix/store/q5hnrq5vw8zm6678zaqjvh648sbva2il-zitadel-2.71.7* has compiled properly and it looks like it works, and given that it compiles at all suffices in the context of this PR for my tastes.
For anything else a NixOS Test might be nice, but testing anything beyond "does it start" sounds like a *lot* of REST API usage which.… maybe some time, but not today.…
