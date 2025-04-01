From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixfmt-tree: fails to format after overriding
Date: Tue, 01 Apr 2025 09:16:09 +0000
Message-ID: <395045.c2768716256@nixpkgs.nixlore.dev>
In-Reply-To: <395045@nixpkgs.nixlore.dev>
References: <395045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395045#issuecomment-2768716256
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, overriding `settings` replaces _all_ settings.

https://github.com/NixOS/nixpkgs/pull/391319 will fix that, by using the module system to merge defaults together with user-supplied settings.
