From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yewtube needs httpx less than 0.28
Date: Mon, 07 Apr 2025 14:10:11 +0000
Message-ID: <396811.c2783478872@nixpkgs.nixlore.dev>
In-Reply-To: <396811@nixpkgs.nixlore.dev>
References: <396811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396811#issuecomment-2783478872
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: the patch above cannot be upstreamed, since the corresponding repository is archived.

Ok, that explains why the current fix proposed on `yewtube` side is downgrading `httpx`.
In order to push the patch upstream, it would probably mean for the `yewtube` maintainers to take over the project `youtube-search-python`, I'll see how this goes on their side.

In the meantime (and it will probably take long on `yewtube` side), what is the best course of actions on `nixpkgs` side?
@FliegendeWurst Are you actually meaning to apply this patch on `nixpkgs` side in the `youtube-search-python` package?
