From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.4.3 -> unstable-2023-12-30
Date: Sat, 30 Dec 2023 15:02:42 +0000
Message-ID: <277367.c1872544261@nixpkgs.nixlore.dev>
In-Reply-To: <277367@nixpkgs.nixlore.dev>
References: <277367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277367#issuecomment-1872544261
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unsure whether `libsignal-ffi` should be its own package or be part of the `mautrix-signal` package. Right now, this PR adds `libsignal-ffi` at version 0.36.1 while the latest version is 0.37.0. I tried running `mautrix-signal` with 0.37.0, but this leads to errors, so the version of `libsignal-ffi` must match unfortunately: https://github.com/mautrix/signal/issues/401
