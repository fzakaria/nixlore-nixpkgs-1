From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 5.1.2 -> 5.1.3
Date: Mon, 15 Jul 2024 19:54:20 +0000
Message-ID: <325349.c2229270197@nixpkgs.nixlore.dev>
In-Reply-To: <325349@nixpkgs.nixlore.dev>
References: <325349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325349#issuecomment-2229270197
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey @felixsinger 👋
> 
> sorry i didn't mean to ignore you - i have been swamped with various things and then got sick for a few days are you making any progress?

Yo!

No worries. Yeah, it seems I've got it just working. A couple of platforms need to be removed. See the update.sh. :)

I'm planning to add more information to the commit message once the CI finished verifying.

By the way, since this is includes a security fix, should this PR have the "1. severity: security" label? I'm not very familiar with the labels.
