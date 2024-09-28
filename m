From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Sat, 28 Sep 2024 11:02:16 +0000
Message-ID: <344222.r2334986664@nixpkgs.nixlore.dev>
In-Reply-To: <344222@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#pullrequestreview-2334986664
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I was thinking about contributing this test to Nixpkgs, too, but I think upstream already has tests to ensure this doesn't regress.

It could be useful for a time to ensure patches aren't removed preemptively, but would likely soon just make tests take longer, I lean either way on that.

---

I've verified that your test example does work on `x86_64-linux` as expected, and that the other NixOS traefik tests doesn't fail from this. This looks good to me, and a severity 9.3 should probably be expedited.

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
