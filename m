From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 11:18:33 +0000
Message-ID: <316252.r2093531261@nixpkgs.nixlore.dev>
In-Reply-To: <316252@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#pullrequestreview-2093531261
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for this, @0x61nas! 😃 👍 

Please find below a few comments and suggestions, mainly to add support for building on darwin.

Is there any way we could remove the dependency on git for building? Upstream seems to offer [`BUILD_OTREE_WITH_GIT_INFO`](https://github.com/fioncat/otree/blob/main/build.rs#L75) and [`CARGO_PKG_VERSION`](https://github.com/fioncat/otree/blob/main/build.rs#L81) could those be helpful here?
