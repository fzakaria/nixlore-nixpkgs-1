From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Wed, 24 Jan 2024 21:27:03 +0000
Message-ID: <282699.c1908944197@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#issuecomment-1908944197
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why only build environmentd and clusterd, are those the only two binaries needed to run materialized 

Yeah, these two are the only ones. Specifically you run `environmentd` and it will spawn `clusterd` processes accordingly although there are a bunch of flags need to be passed in. It'd be useful to include a script/service that brings up everything but that can be a separate PR
