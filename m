From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.4 -> 7.2.5
Date: Mon, 20 May 2024 15:15:50 +0000
Message-ID: <312918.c2120667547@nixpkgs.nixlore.dev>
In-Reply-To: <312918@nixpkgs.nixlore.dev>
References: <312918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312918#issuecomment-2120667547
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the number of packages that are going to be rebuilt this should probably target`staging`.

Nothing is flagged as security related in the [changelog](https://github.com/redis/redis/releases/tag/7.2.5), is the security label needed?

Beside that, the change looks good and work as expected from the quick tests I made.
