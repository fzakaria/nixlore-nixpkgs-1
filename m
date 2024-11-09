From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Sat, 09 Nov 2024 17:13:06 +0000
Message-ID: <350736.c2466302086@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2466302086
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the other maintainer who has been working on cleaning up our OpenJDK packaging, agreed that it was preferable to have it in that language 
> It also made it basically impossible for me to run on macOS

Fair enough, I didn't consider macOS (I don't have a mac, but it'd be nice to improve the macOS build)

> refs/tags/jdk-23.0.1+11 is a correct version to update to, what’s the problem?

In that case, something else is going on, or I'm missing something. The update script was executed, but I don't see a PR to update jdk23 to `23.0.1`
