From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: replace `withAda` with `languages`
Date: Sat, 17 May 2025 14:37:32 +0000
Message-ID: <407978.c2888432429@nixpkgs.nixlore.dev>
In-Reply-To: <407978@nixpkgs.nixlore.dev>
References: <407978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407978#issuecomment-2888432429
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is the problem that is solved?
> 
> According to @WeirdTreeThing `c++` is needed in some cases to build chrome EC firmware. We also noticed that Ada support causes bigger binaries, which in particular causes issues on google-kukui.
> 
> This PR introduces flexibility for these and other use cases which may come up.

This package does not cover the chrome ec firmware.
