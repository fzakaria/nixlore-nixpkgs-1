From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud26: 26.0.7 -> 26.0.8, nextcloud27: 27.1.2 -> 27.1.3
Date: Sun, 29 Oct 2023 23:15:24 +0000
Message-ID: <263979.c1784262641@nixpkgs.nixlore.dev>
In-Reply-To: <263979@nixpkgs.nixlore.dev>
References: <263979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263979#issuecomment-1784262641
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These NixOS tests fail:
* `nixosTests.nextcloud.with-declarative-redis-and-secrets26`
* `nixosTests.nextcloud.with-declarative-redis-and-secrets27`
* `nixosTests.nextcloud.with-postgresql-and-redis26`
* `nixosTests.nextcloud.with-postgresql-and-redis27`
