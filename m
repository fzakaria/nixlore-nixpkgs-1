From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Tue, 08 Oct 2024 00:27:29 +0000
Message-ID: <336261.c2398282281@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2398282281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something for future work: right now we push manual `master` → `staging-next` → `staging` merges directly to those branches, because opening a PR for them includes all the commits being merged in, causing mass pings in miniature. Similarly, the `staging-next` → `master` pull requests ping a lot of people for questionable value. It’d be nice if this machinery could detect such merge PRs and avoid pinging all the code owners.
