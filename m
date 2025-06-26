From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Thu, 26 Jun 2025 12:14:23 +0000
Message-ID: <420068.c3008278681@nixpkgs.nixlore.dev>
In-Reply-To: <420068@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#issuecomment-3008278681
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this package is working on linux and broken on darwin. https://github.com/NixOS/nixpkgs/pull/420196 will fix it on darwin, so ideally that'd be merged first.

That said, it shouldn't block this PR, assuming it will be merged eventually.

I haven't marked the package as "broken" on darwin because I assume https://github.com/NixOS/nixpkgs/pull/420196 will be merged soon.

I haven't marked this PR as a draft, because I assume it can still be merged as-is.
