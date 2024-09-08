From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.skops: conditionally disable unit test that segfaults on Darwin
Date: Sun, 08 Sep 2024 21:24:30 +0000
Message-ID: <340596.c2336828947@nixpkgs.nixlore.dev>
In-Reply-To: <340596@nixpkgs.nixlore.dev>
References: <340596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340596#issuecomment-2336828947
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the intended meaning was “there’s no point to using `stdenvNoCC` rather than `stdenv` because the machinery this package uses already depends on the full `stdenv`”, not that you can omit the argument entirely.
