From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Sun, 02 Jun 2024 20:11:20 +0000
Message-ID: <278925.c2144006891@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2144006891
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/316726, the UX of `melpaBuild` should be on a par with `elpaBuild` and `trivialBuild`.

Given that it has fewer issues than `trivialBuild` and that its requirement for `src` is looser than `elpaBuild`, it should be recommended as the default builder for manual packages.
