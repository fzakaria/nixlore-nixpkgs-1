From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Zero_Hydra_Failures?=
Date: Sun, 26 Nov 2023 22:53:05 +0000
Message-ID: <265948.c1826928089@nixpkgs.nixlore.dev>
In-Reply-To: <265948@nixpkgs.nixlore.dev>
References: <265948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265948#issuecomment-1826928089
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I decided to keep on looking if I can maybe create PRs for another couple of builds when/if I have the time to do so (with some success: #270233). Since ZHF is a thing, I assume such drive-by-PRs are still beneficial on the whole.

Awesome work! Yeah these contributions are always welcome. Generally I think we should prefer fixing more bugs over adding features. Though also some work can get rather tedious, so we should also invest some time in trying to improve automation (this generally requires rather deep knowledge though).

> Since I'm still new to this: Is there some protocol to such fixes? Do I simply tag the listed maintainers? Or will they be notified by some automation anyway? Should I specify something along the lines of "I don't really care about this package, I'm simply trying to reduce Hydra failures"?

The listed maintainers should automatically be requested for a review if you use the `<pkgname>: ...` [commit convention](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions). But sometimes people effectively maintaining a package aren't listed in the maintainers field, so feel free to check the Git history to figure that out and ping other relevant people.

It can totally happen that PRs aren't getting reviewed though. It's not great but it's because Nixpkgs has a lot less reviewers than committers. So to combat that, I recommend reviewing others PRs, so that committers have an easier time merging it.
