From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak-client: 5.0.0-beta77 -> 6.0.0-beta2
Date: Sun, 26 Jan 2025 09:30:45 +0000
Message-ID: <376896.r2574182998@nixpkgs.nixlore.dev>
In-Reply-To: <376896@nixpkgs.nixlore.dev>
References: <376896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376896#pullrequestreview-2574182998
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for making progress on https://github.com/NixOS/nixpkgs/pull/376274 !

Eval is failing because this also needs to be updated to call `client6`: https://github.com/NixOS/nixpkgs/blob/cf582f36e27e7118c2c2d99456f8ae91d77649c8/pkgs/top-level/all-packages.nix#L15305

Probably we should make an alias with a warning for `teamspeak5_client = teamspeak6_client`.

Fixes https://github.com/NixOS/nixpkgs/issues/376152
