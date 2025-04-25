From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix typo in build-image with -A given
Date: Fri, 25 Apr 2025 13:45:39 +0000
Message-ID: <401728.c2830483016@nixpkgs.nixlore.dev>
In-Reply-To: <401728@nixpkgs.nixlore.dev>
References: <401728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401728#issuecomment-2830483016
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fine with me! The work on build-image pre-dates (my knowledge of) nixos-rebuild-ng. maintaining two implementations just makes the feature a bit more annoying to work with and -ng includes a test suite covering at least a bit of this :)

I think the fact that you did the same change in the 2 projects and only one broke and needed 2 PRs to fix subsequent issues is telling a good story in why we should deprecate the non-ng soon :).
