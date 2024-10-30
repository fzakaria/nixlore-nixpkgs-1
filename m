From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lighthouse: add `package` option to service
Date: Wed, 30 Oct 2024 20:46:14 +0000
Message-ID: <285005.r2406274296@nixpkgs.nixlore.dev>
In-Reply-To: <285005@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005#pullrequestreview-2406274296
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using `lib.getExe` is greatly preferred as it makes any possible changes forwards-compatible, otherwise great job, hopefully we can get this merged asap.
