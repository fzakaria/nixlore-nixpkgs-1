From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Sun, 04 Feb 2024 22:05:24 +0000
Message-ID: <286360.c1925940768@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1925940768
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just from reading the code, it looks unobjectionable.
> 
> What I'm not entirely clear on is why this is necessary. What problem does it address?

From my understanding, when using `ro-bind` for symlinks (or perhaps regular files in general), it would result empty file in the fhs environment. See bug https://github.com/NixOS/nixpkgs/issues/258359 as an example.
