From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 26 Oct 2024 02:27:01 +0000
Message-ID: <347222.c2439184908@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439184908
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so I tried building with `nix-build` instead and it shows the full log while doing it. And looks like my system is killing `rustc` when building `gkrust`, probably because it is using too many resources. I'll try to build it without anything else open to see if it doesn't happen again

Interesting results! What is the specs of your computer, im curious :p

EDIT: also can you try compiling just `firefox`? if you get the same issue it is unrelated to this package
