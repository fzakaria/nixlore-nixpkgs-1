From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 03:23:24 +0000
Message-ID: <336261.r2347009758@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#pullrequestreview-2347009758
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me, thanks for working on this. I think that aside from just avoiding the ping spam it's gonna be very useful for making maintainers aware of changes to their packages that can often slip past them. I can't wait to try this on some of the many k8s related paths in nixpkgs :p

---

Maybe this should be put into draft status until https://github.com/NixOS/org/issues/31 has been solved? It's probably the easiest way to avoid an accidental merge.

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
