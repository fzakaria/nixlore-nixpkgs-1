From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 28 Oct 2026 06:59:10 +0000
Message-ID: <376299.c6462803855@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-6462803855
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in addition to bun's [offline deps support](https://github.com/NixOS/nixpkgs/issues/335534#issuecomment-5842641688) the new v1.4.4 has a [cache pack/unpack](https://bun.sh/blog/bun-v1.4.4#bun-pm-cache-pack-unpack-and-prune) command which may solve some of the hash-churn issues
