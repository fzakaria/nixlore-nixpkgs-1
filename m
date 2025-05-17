From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: replace `withAda` with `languages`
Date: Sat, 17 May 2025 14:18:40 +0000
Message-ID: <407978.c2888422359@nixpkgs.nixlore.dev>
In-Reply-To: <407978@nixpkgs.nixlore.dev>
References: <407978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407978#issuecomment-2888422359
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the problem that is solved?

According to @weirdtreething `c++` is needed in some cases to build chrome EC firmware. We also noticed that Ada support causes bigger binaries, which in particular causes issues on google-kukui.

This PR introduces flexibility for these and other use cases which may come up.
