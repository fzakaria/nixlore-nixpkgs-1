From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sun, 13 Apr 2025 18:57:55 +0000
Message-ID: <398122.c2800077740@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#issuecomment-2800077740
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we easily give feedback to contributers why eval is failing in the CI but not for them locally?

I think it's good enough, i.e. it'll tell users about the Nix version that is failing. In any case a slightly confusing error message is better than silently breaking channels. It's unnecessary imo to block this on investing a ton of time into making this a little clearer by parsing the error output or whatever. (As a side note, if someone is looking for a “fun” project, they could try adding github actions annotations so that eval errors from CI show up in the diff viewer in the PR view.)
