From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tensoflow-bin: unsupported configuration: x86_64-darwin_312` / `beets-2.0.0` evaluation error
Date: Mon, 18 Nov 2024 16:13:00 +0000
Message-ID: <356030.c2483494650@nixpkgs.nixlore.dev>
In-Reply-To: <356030@nixpkgs.nixlore.dev>
References: <356030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356030#issuecomment-2483494650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't return me that eval error with `jaraco-path`, but rather:

That's because you got the error on `aarch64-darwin` instead.
