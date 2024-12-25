From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/generic/make-derivation.nix: format with nixfmt-rfc-style
Date: Wed, 25 Dec 2024 00:58:36 +0000
Message-ID: <368004.r2522254411@nixpkgs.nixlore.dev>
In-Reply-To: <368004@nixpkgs.nixlore.dev>
References: <368004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368004#pullrequestreview-2522254411
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think reformatting is a good idea as makes `git blame` harder to use. I agree waiting for tree wide which will add the rev to `.git-blame-ignore-revs`.
