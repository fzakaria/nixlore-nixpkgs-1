From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ytermusic: return cargo.lock to git version
Date: Mon, 17 Mar 2025 00:05:51 +0000
Message-ID: <390235.c2727732481@nixpkgs.nixlore.dev>
In-Reply-To: <390235@nixpkgs.nixlore.dev>
References: <390235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390235#issuecomment-2727732481
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the merge bot, that can only be used by maintainers of a package (found under `meta.maintainers` in a `default.nix` / `package.nix`) on a PR that modifies said package. As you do not maintain `ytermusic`, this failed for you.

Once you have fixed your commits, your PR can be reviewed and other contributors can offer feedback and / or approve your PR after having built your package using `nix`. Once enough approving reviews have come in (usually 2), someone with merge permissions will merge your changes and close your PR for you.

I hope that has made things clearer 😄
