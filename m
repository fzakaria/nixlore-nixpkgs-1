From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: 0.67.0 -> 0.77.0
Date: Mon, 25 Dec 2023 09:28:27 +0000
Message-ID: <276592.c1868885471@nixpkgs.nixlore.dev>
In-Reply-To: <276592@nixpkgs.nixlore.dev>
References: <276592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276592#issuecomment-1868885471
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin failure in CI:

```
error: writing to file: No space left on device
```

Doesn't seem to reflect a real, reproducible failure of this package on Darwin... I'm merging.
