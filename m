From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.26.0 -> 1.27.7
Date: Mon, 01 Sep 2025 14:29:37 +0000
Message-ID: <421021.c3242583603@nixpkgs.nixlore.dev>
In-Reply-To: <421021@nixpkgs.nixlore.dev>
References: <421021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421021#issuecomment-3242583603
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #439213, which fixes the `mailpit.tests.version` error seen by the bot, because it tries to make a http request.

> Are the darwin failures "expected"? if so and if we can't fix them, can we mark the package as broken there?

The `/etc/protocols` error is expected with `sandbox = true`. Hydra only builds with `sandbox = relaxed` on Darwin.
