From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Clarify that fetchPypi is not preferred for python
Date: Fri, 30 May 2025 01:15:48 +0000
Message-ID: <405714.c2920960612@nixpkgs.nixlore.dev>
In-Reply-To: <405714@nixpkgs.nixlore.dev>
References: <405714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405714#issuecomment-2920960612
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient the discussion that spurred this change happened in Matrix channel. I won't find the exact quote right now, but the gist is that @mweinelt suggested that, in general, nixpkgs gives slight preference to pulling sources from forges (github, gitlab etc.). For python, this becomes more of a preference because it's common for package owners to upload half-broken sdist packages to pypi (without tests, docs, etc.) so it's easier to deal with git tarballs directly.
