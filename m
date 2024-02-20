From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock: init
Date: Tue, 20 Feb 2024 18:04:24 +0000
Message-ID: <289231.c1954783178@nixpkgs.nixlore.dev>
In-Reply-To: <289231@nixpkgs.nixlore.dev>
References: <289231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289231#issuecomment-1954783178
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great! I sadly don't have a use case to test this with atm, as most projects I work with either use `Yarn` or `pnpm`, though I still want to give my two cents:

- I think `fetchNpmDeps` and `fetchNpmLock` should be combined into one function. The names are currently not distinctive enough, and I feel like it would cause a lot of confusion about which one you should use
- I think it would be great to have some tests for these. I might even contribute some if help is needed here!
