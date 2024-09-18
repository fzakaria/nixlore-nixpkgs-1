From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-i18next-gen: init at 1.1.0
Date: Wed, 18 Sep 2024 23:08:45 +0000
Message-ID: <320127.c2359603955@nixpkgs.nixlore.dev>
In-Reply-To: <320127@nixpkgs.nixlore.dev>
References: <320127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320127#issuecomment-2359603955
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I had a quick look. It seems that both elm-land and elm-pages started depending on packages that are pulling native dependencies like esbuild. It would be probably possible to patch these away but then there is also this bug https://github.com/npm/cli/issues/4828

I'm myself not really invested in these two packages - never used either of them. So I would consider simply marking them as broken.
