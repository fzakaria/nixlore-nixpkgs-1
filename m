From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Tue, 20 Jan 2026 06:32:08 +0000
Message-ID: <379688.c3771254888@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#issuecomment-3771254888
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb I'm not optimistic it'd get merged in upstream either. Even if it did, there hasn't been a release in 6 years.

I would also prefer replacing certmgr but that seems like a lot of work getting a replacement setup and providing a migration plan for existing users of kubernetes `easyCerts`.
