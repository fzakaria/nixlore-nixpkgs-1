From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.4 -> 1.7.5
Date: Fri, 29 Nov 2024 06:28:32 +0000
Message-ID: <359505.c2507168343@nixpkgs.nixlore.dev>
In-Reply-To: <359505@nixpkgs.nixlore.dev>
References: <359505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359505#issuecomment-2507168343
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rolled back to just `1.7.5` update.

`1.7.6` breaks `python3.12-word-count-0.13.2.drv` as:

```
    | packaging.metadata.InvalidMetadata: '2.4' is not a valid metadata version
```
