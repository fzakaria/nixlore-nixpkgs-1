From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] besu: Use jemalloc & add tests
Date: Mon, 29 Jan 2024 13:14:54 +0000
Message-ID: <282523.c1914674374@nixpkgs.nixlore.dev>
In-Reply-To: <282523@nixpkgs.nixlore.dev>
References: <282523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282523#issuecomment-1914674374
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I checked the output from `ofBorg` for the darwin-build and also checked besu's [source code](https://github.com/hyperledger/besu/blob/main/besu/src/main/java/org/hyperledger/besu/cli/ConfigurationOverviewBuilder.java#L366). Actually, usage of `jemalloc` is only recommended for Linux. I adapted the the code accordingly.
