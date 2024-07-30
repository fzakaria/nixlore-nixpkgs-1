From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Tue, 30 Jul 2024 19:43:04 +0000
Message-ID: <324693.r2208542471@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#pullrequestreview-2208542471
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great work! Don't know if my approval mean much - but I think this overall makes Xen way more easily maintainable now!

As there aren't any automated dom0 tests, if the code looks fine from both a Xen and Nixpkgs perspective, and you're able to manually test dom0 with some domU's, shouldn't we just consider merging and let any issues be fixed in upcoming PRs, given that you're the maintainer going forward? :hugs:

Reviewed-by: radhus <radhus@users.noreply.github.com>
