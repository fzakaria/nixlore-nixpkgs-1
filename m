From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 17:18:46 +0000
Message-ID: <354526.c2466303698@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2466303698
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no, my mistake, the culprit wasn't the `psql` invocation, but the `pg_dump` which makes a lot more sense given that we indeed had postgresql_16 packaged for a while with 15 being the default.

Apologies!

But in that case, we can keep it that way and add new majors early (as we've done already). Sorry for the noise :see_no_evil:
