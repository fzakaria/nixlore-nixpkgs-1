From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fh
Date: Tue, 18 Feb 2025 15:27:11 +0000
Message-ID: <331240.c2666049357@nixpkgs.nixlore.dev>
In-Reply-To: <331240@nixpkgs.nixlore.dev>
References: <331240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331240#issuecomment-2666049357
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@modisek
That issue was fixed with update PR - #331327
Currently builds on hydra on 4 main platforms are green (on both `nixos-unstable` and `nixos-24.11`), so unless you use pinned nixpkgs that old it should not be related.
If you still see build failure on current channel, I would recommend creating new issue with logs.
