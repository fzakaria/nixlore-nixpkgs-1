From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-source: rename to signal-desktop
Date: Wed, 16 Apr 2025 16:09:40 +0000
Message-ID: <399198.c2810061018@nixpkgs.nixlore.dev>
In-Reply-To: <399198@nixpkgs.nixlore.dev>
References: <399198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399198#issuecomment-2810061018
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update script of `signal-desktop-bin` also needs to be updated due to rename.

Thanks, will do.

> This is a breaking change for darwin users that still reference `signal-desktop` since it will not build for them, are we okay with that?

Ugh, the source build for darwin not working indeed makes this a bit annoying.

I don't know. I personally think it also makes more sense for Darwin users to explicitly reference to `signal-desktop-bin` instead of `signal-desktop` silently pulling in a binary version. I'll update the release notes, mentioning people on Darwin need to update their configs and refer to `signal-desktop-bin` there. Maybe this motivates some Darwin user to fix the source build there too ;-)
