From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc (cross-compiled from Darwin)
Date: Thu, 11 Apr 2024 07:18:06 +0000
Message-ID: <303193.c2049068792@nixpkgs.nixlore.dev>
In-Reply-To: <303193@nixpkgs.nixlore.dev>
References: <303193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303193#issuecomment-2049068792
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* APFS can do case-sensitive volumes, so I'll probably file a bug for the two relevant Nix installers to consider doing that (credits to @lheckemann for bringing this up)
* we'll probably don't need the `ADVISORIES` file anyways, so we can probably mess around with some fetchpatch-like construct. Will try to do so soonish.
