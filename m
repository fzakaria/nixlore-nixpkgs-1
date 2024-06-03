From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 16:18:44 +0000
Message-ID: <316252.c2145626081@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#issuecomment-2145626081
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way we could remove the dependency on git for building?

in v0.1.0 i dont think so

>  Upstream seems to offer [`BUILD_OTREE_WITH_GIT_INFO`](https://github.com/fioncat/otree/blob/main/build.rs#L75) and [`CARGO_PKG_VERSION`](https://github.com/fioncat/otree/blob/main/build.rs#L81) could those be helpful here?

oh, that's would help ofc, i think with this we can remove `git` from our native build deps. but we have to wait until they release these modifications
