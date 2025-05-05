From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 20:26:20 +0000
Message-ID: <404226.c2852251110@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2852251110
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about fetch issues as described here? [#404226 (comment)](https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2849491409) I still get them when running `nixpkgs-review`.

:thinking: yep, the lux-lua source doesn't seem right. There's no `v0.1.0` tag. I wonder why nixpkgs-review is working on my end.
