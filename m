From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 08:57:11 +0000
Message-ID: <281805.c1911695870@nixpkgs.nixlore.dev>
In-Reply-To: <281805@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#issuecomment-1911695870
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the place to patch: https://github.com/benmwebb/dopewars/blob/b98cbc8bddada17be48bb000a7fe8d7d3da06f18/src/dopewars.c#L2797

Or you could also use `makeWrapper` to specify the scorefile by default
