From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] nixos/regreet: Unclear NixOS rebuild failure wiith `regreetd` package.
Date: Fri, 27 Sep 2024 20:02:48 +0000
Message-ID: <344915.c2379969641@nixpkgs.nixlore.dev>
In-Reply-To: <344915@nixpkgs.nixlore.dev>
References: <344915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344915#issuecomment-2379969641
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a very complex config. Even a minimal config would take a while to create.

However, I've rolled back the Nixpkgs inputs, and I've got a known working Flake on [this](https://github.com/NixOS/nixpkgs/commit/23cbb250f3bf4f516a2d0bf03c51a30900848075) 24.05 commit. There's no issues building on that commit. All of my configs use 24.05 as a base, and `greetd` is enabled in conjunction with the linked SHA-1.

EDIT: I thought it broke, but I'm just getting confused. Ignore the previous edit. It definitely builds with that linked SHA. I'm just getting confused.
