From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: add tests
Date: Tue, 20 Aug 2024 22:19:14 +0000
Message-ID: <331469.c2299858205@nixpkgs.nixlore.dev>
In-Reply-To: <331469@nixpkgs.nixlore.dev>
References: <331469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331469#issuecomment-2299858205
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems mlkit is a pretty lengthy build, on hydra it takes over 1h. On my machine i now observe it using a single core in `make mlkit_basislibs`, is it possible to enable parallelization?
