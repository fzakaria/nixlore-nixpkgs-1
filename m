From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: unpin cryptography, nitrokey-app2: 2.1.5 -> 2.2.2, fix qt somewhat
Date: Tue, 07 May 2024 18:14:11 +0000
Message-ID: <304110.c2099030798@nixpkgs.nixlore.dev>
In-Reply-To: <304110@nixpkgs.nixlore.dev>
References: <304110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304110#issuecomment-2099030798
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. i have no idea where exactly this problem is coming from. i've tried building `pynitrokey` from this pr branch, from this branch rebased onto `nixos-stable` and from this branch merged into `master`. none of those throws the error you mentioned. running `nixpkgs-review` on any of those three commits does throw the error though despite building the exact same store paths... even running this with `env -i result/bin/nitropy list' works. i think this is some kind of issue with the environment in the review shell `nixpkgs-review` builds.
