From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: mark darwin platforms as badPlatforms
Date: Sun, 30 Mar 2025 03:02:51 +0000
Message-ID: <392215.c2764356989@nixpkgs.nixlore.dev>
In-Reply-To: <392215@nixpkgs.nixlore.dev>
References: <392215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392215#issuecomment-2764356989
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Mapnik looks working in [Homebrew](https://formulae.brew.sh/formula/mapnik#default) .
>
> Following the clues I would guess they are not using `libc++`.

I believe `macOS` does use `libc++`, but rather a version `<19`.

https://developer.apple.com/xcode/cpp/

`macOS` in GitHub Actions shows `AppleClang 16.0.0.16000026`
