From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 13 Oct 2024 08:20:25 +0000
Message-ID: <344925.c2408879442@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2408879442
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect wal2json to be fine with this if the tests pass, and I can't think of any reason sandboxing would break it.

@ofborg test postgresqlPackages.wal2json.passthru.tests
