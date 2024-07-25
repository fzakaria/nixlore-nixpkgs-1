From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use .finalPackage for ease of overriding
Date: Thu, 25 Jul 2024 10:54:50 +0000
Message-ID: <329662.c2250045095@nixpkgs.nixlore.dev>
In-Reply-To: <329662@nixpkgs.nixlore.dev>
References: <329662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329662#issuecomment-2250045095
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m OK with merging this now, doesn’t look like there would be any conflicts. I’d like to avoid PR #327653 becoming de-facto fork of Node.js package, even if temporarily 😅
Nixpkgs review process for non-trivial changes is already slow as hell and occasionally adding small changes on top wouldn’t help with that.
