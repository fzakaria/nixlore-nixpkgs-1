From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix typo in build-image with -A given
Date: Fri, 25 Apr 2025 13:38:16 +0000
Message-ID: <401728.c2830463374@nixpkgs.nixlore.dev>
In-Reply-To: <401728@nixpkgs.nixlore.dev>
References: <401728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401728#issuecomment-2830463374
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> To be completely honest we should just deprecate `nixos-rebuild`. I am waiting for the release cut for 25.05 to happen so I can switch `nixos-rebuild-ng` as the default and mark `nixos-rebuild` as deprecated.

Fine with me! The work on build-image pre-dates (my knowledge of) nixos-rebuild-ng. maintaining two implementations just makes the feature a bit more annoying to work with and -ng includes a test suite covering at least a bit of this :)
