From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: eval for pkgsStatic
Date: Tue, 03 Dec 2024 19:24:08 +0000
Message-ID: <361529.c2515399041@nixpkgs.nixlore.dev>
In-Reply-To: <361529@nixpkgs.nixlore.dev>
References: <361529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361529#issuecomment-2515399041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the `x86_64-musl` job [doesn't return any attr paths](https://github.com/NixOS/nixpkgs/actions/runs/12146586920?pr=361529), but I think that's expected the way I hacked this up here. Eval took long enough locally, that I assume it did still evaluate *something*, but I might be wrong. At least freebsd and cygwin failed evaluation locally, so something was surely happening there.

What do we need to do to make this reality (and useful)?
