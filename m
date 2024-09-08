From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 21:17:08 +0000
Message-ID: <340596.c2336827053@nixpkgs.nixlore.dev>
In-Reply-To: <340596@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596#issuecomment-2336827053
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak when I removed `stdenv,` from the inputs, ofBorg reported a syntax error in `    ++ lib.optionals stdenv.isDarwin [`. Perhaps `buildPythonPackage` doesn't pass it through? So I had to put it back into the inputs.
