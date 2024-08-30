From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.21.0 -> 0.23.2
Date: Fri, 30 Aug 2024 15:35:49 +0000
Message-ID: <326606.c2321651578@nixpkgs.nixlore.dev>
In-Reply-To: <326606@nixpkgs.nixlore.dev>
References: <326606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326606#issuecomment-2321651578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I fail to see much value in this review here: apart from the valid thing about `installCheckPhase` you're not only pointing out stuff that's completely orthogonal to this change. The main reason why this isn't merged is because I really want more testers here.

Complaints about formatting and this religious, unnuanced "`with` super-bad" are something that should be done by a linter in a CI pipeline _at best_. In fact, there's even a process in place for getting all of nixpkgs formatted gradually. I'm doing this for a few years now and I frequently observed that people have different opinions and will enforce different practices, at worst they even contradict. For me, it may be easy to counter that, but I'm convinced that this is a super frustrating experience for new committers if their changes are blocked on the opinions of maintainers.

If you care that deeply about this stuff, you're free to help out with getting RFC166 fully implemented. But pushing for _arbitrary_ things in individual PRs won't help much in the longrun.
