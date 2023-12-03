From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Sun, 03 Dec 2023 21:07:02 +0000
Message-ID: <271473.c1837600566@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1837600566
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's API-compatible, I'd be in favour of removing the old, putting an alias in its place and replacing the remaining usages of `libelf` with `elfutils`.

It actually requires `zstd`, so it's not drop-in replacement, as I see it.
