From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 06 Oct 2025 14:33:39 +0000
Message-ID: <388463.c3372012518@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3372012518
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does anyone have any remarks / comments / suggestions left? I'd really like to land this before 25.11 :)

I'll test it once more, but last time I tried the Sieve bits were still an issue and that seems to be a regression to me - I didn't need to add pigeonhole previously, and I do need to now.
