From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 16 Sep 2024 14:17:48 +0000
Message-ID: <341596.c2353060072@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2353060072
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so actually, it should be called zfs_staging

I’m not opposed to that name, but I also don’t think it’s much better than what we have. I assume the current name is to match Nixpkgs version nomenclature with regard to “unstable” (see below).

> (and perhaps have a version set to e.g. 2.2.7-staging)?

No, as no such version exists upstream. [Nixpkgs version policy](https://github.com/NixOS/nixpkgs/blob/38aad8a814740981babd83bbf7676a1f3891bac4/pkgs/README.md#versioning) is that pre-release versions lacking an assigned version are named `x.y.z-unstable-YYYY-MM-DD`, where `x.y.z` is the expected next version. This is not only for consistency but also to ensure version comparison works as expected.

---

Nevertheless, I think the above two points are mostly orthogonal to this PR (though the feedback and discussion is still worthwhile in general).
