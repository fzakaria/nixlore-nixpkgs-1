From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: cache dir is not cleared upon version upgrade
Date: Wed, 02 Oct 2024 22:22:32 +0000
Message-ID: <346016.c2389789723@nixpkgs.nixlore.dev>
In-Reply-To: <346016@nixpkgs.nixlore.dev>
References: <346016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346016#issuecomment-2389789723
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit of a problematic situation. On one end this kind of breaking behaviour should have been covered by `system.stateVersion`, and on the other there's no reasonable way for us to introduce "cache wiping" logic that would be safe and **not** a maintenance burden.

I feel like this type of issue should be brought to the attention of upstream. Surely they do not expect you to just wipe your configuration every single update right?
