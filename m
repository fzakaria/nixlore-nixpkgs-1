From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 16:41:12 +0000
Message-ID: <264148.r1702992679@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#pullrequestreview-1702992679
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello @imrying, welcome to nixpkgs!

There's quite a bit to go through here, especially considering that introducing `mkDub` is the start of a new language ecosystem. Some of the code just needs cleanup, and some other things are in direct contrast with our guidelines. I'd urge you to at least skim through [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) and [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) to get a better idea of which guidelines are in place. I'm planning to leave some more particular comments in a little while.
