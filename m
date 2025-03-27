From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] lorem: 1.4 -> 1.5
Date: Thu, 27 Mar 2025 06:58:54 +0000
Message-ID: <393580.c2756933449@nixpkgs.nixlore.dev>
In-Reply-To: <393580@nixpkgs.nixlore.dev>
References: <393580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393580#issuecomment-2756933449
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this does not build on 24.11

```
error: failed to parse manifest at `/build/source/Cargo.toml`

Caused by:
  feature `edition2024` is required
```
