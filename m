From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 18:36:54 +0000
Message-ID: <316252.c2145872421@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#issuecomment-2145872421
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a TODO comment in the package regarding removal of the `git` dependency via use of [BUILD_OTREE_WITH_GIT_INFO](https://github.com/fioncat/otree/blob/main/build.rs#L75) and [CARGO_PKG_VERSION](https://github.com/fioncat/otree/blob/main/build.rs#L81) for the next release might helpful. What do you think, @0x61nas?
