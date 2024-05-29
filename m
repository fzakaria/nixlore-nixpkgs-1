From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Wed, 29 May 2024 02:55:11 +0000
Message-ID: <315415.c2136424669@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2136424669
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree the override is annoying. But the purpose is to make sure people who know what they need, can do the override, while being 100% sure we don't break people on older hardware. This is mostly my inexperience with intel gpu drivers and dispatch, so I'm sorry I don't know for sure.
