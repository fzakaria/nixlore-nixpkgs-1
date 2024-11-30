From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Sat, 30 Nov 2024 18:13:37 +0000
Message-ID: <360215.c2509130622@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2509130622
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @r-vdp can you test this PR and see if `--target-host` works with `test`?

Do not forget to pass `--fast` while testing otherwise it will try to do the re-exec and load the older `nixos-rebuild-ng`.
