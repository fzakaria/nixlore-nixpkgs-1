From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Tue, 09 Jul 2024 23:49:08 +0000
Message-ID: <325935.c2219033804@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#issuecomment-2219033804
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SGTM. Just in case, I did also post an alternate patch. #325968

If we're going ahead with this PR, I think I want to do the following:

- [x] Update fetchpatch calls to use canonical GitLab upstream
- [x] Possibly port in the commits re-enabling tests that I put in #325968 
- [x] Possibly port in the Python 3.13 Nose fix in #325968 (just a patch to the derivation, not the source)
