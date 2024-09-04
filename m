From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glamoroustoolkit: 1.0.11 -> 1.0.42
Date: Wed, 04 Sep 2024 18:31:29 +0000
Message-ID: <339546.c2329724516@nixpkgs.nixlore.dev>
In-Reply-To: <339546@nixpkgs.nixlore.dev>
References: <339546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339546#issuecomment-2329724516
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe because wayland?

That's a bug.  I only tested with an image present, in which case it works:

```
mkdir gt
cd gt
GlamorousToolkit-GetImage
GlamorousToolkit
```

I'll follow up on the bug.

Thanks!
