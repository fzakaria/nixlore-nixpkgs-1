From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka v1.3.191 breaks when running print-deps --format classpath
Date: Wed, 07 Aug 2024 19:36:09 +0000
Message-ID: <333029.c2274210299@nixpkgs.nixlore.dev>
In-Reply-To: <333029@nixpkgs.nixlore.dev>
References: <333029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333029#issuecomment-2274210299
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's pretty embarassing. Sorry for the pings everyone and thanks a lot @DerGuteMoritz.

I do have `DEPS_CLJ_TOOLS_DIR` set, but unintentionally. I have a wrapper script that handles my virtual terminals based on current virtual desktop, screen, etc. that's written in babashka and my shell inherits `DEPS_CLJ_TOOLS_DIR` that way.
