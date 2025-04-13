From: "myypo" <myypo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restate: 1.1.6 -> 1.2.2
Date: Sun, 13 Apr 2025 14:03:04 +0000
Message-ID: <397091.c2799965340@nixpkgs.nixlore.dev>
In-Reply-To: <397091@nixpkgs.nixlore.dev>
References: <397091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397091#issuecomment-2799965340
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now another test is timing out: `restatectl_smoke_test` .

Might be related: https://github.com/restatedev/restate/issues/3043

We either have to `--skip restatectl_smoke_test` or disable tests altogether.
It takes me over an hour to build the test build with `buildRustPackage`, so these integration tests are pretty hard to troubleshoot in the nixpkgs environment.
