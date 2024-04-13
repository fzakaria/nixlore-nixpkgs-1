From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 10:42:38 +0000
Message-ID: <302136.c2053608037@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2053608037
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a baseline working setup for nginx is nice to have, even if people deploy differently as it can show which endpoints exist and which extra config you may need. Of course, it would be preferable to have that for all web servers, the same as it would be the best to have automatic setup for any database people may choose.

But for the sake of maintainability I would say it's enough if you setup the software stack you use and if someone wants a complete setup for e.g., Postgres and Apache, they can always post their own pull request.

If you have a very special nginx setup and thus no need for an option as part of the module I can also offer to help maintain that part.  I would use this option, making it easier to maintain, and then you don't have to maintain things you may not need.
