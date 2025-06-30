From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut,sourcehut.*,nixosTests.sourcehut: drop
Date: Mon, 30 Jun 2025 09:13:06 +0000
Message-ID: <417025.c3018395808@nixpkgs.nixlore.dev>
In-Reply-To: <417025@nixpkgs.nixlore.dev>
References: <417025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417025#issuecomment-3018395808
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry for my late response, had my finals over the last weeks.

Short answer: I'm on board with this.

Long answer: I have originally took co-maintainership of sourcehut.* as I was actively using it at that time. Since then (~2 years at this point, I think?) things changed I migrated away from a personal sourcehut instance.

But already at that time it was clear that sourcehut will always be (slightly) broken on nixpkgs. It's a large(-ish) project, broken up into a complex web of microservices, built on a combination of Python and Go. 
@eadwu and I tried to work on it, but I've had pull requests taking 6+(!) months to get merged, due to the above-mentioned complexity, python-dependencies that need to be overriden and lots of bike-shedding.

I tried to keep updating the packages in a semi-regularly manner, but finally, the last point above just got me completely burned out, at least w.r.t. to this package.
