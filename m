From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Tue, 15 Jul 2025 22:17:14 +0000
Message-ID: <424105.c3075917692@nixpkgs.nixlore.dev>
In-Reply-To: <424105@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#issuecomment-3075917692
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have too many near‐indistinguishable OpenJDK builds in Nixpkgs, and they receive insufficient maintenance as it is.

This is true, but (as I explain above) long-term, I think Temurin is probably the most important build to have and support.

IMO the core Nix Java community (which I hope to join) should support: **OpenJDK**, **Temurin**, and **GraalVM-CE**. The other JDKs can be supported by separate teams or removed if unsupported. I'm also hoping we can develop some common tools to make maintaining the various JDKs easier.

(I should add that in the short run, I've found there are things provided by Zulu and GraalVM-Oracle that are not currently provided by the three I recommend above for long-term Nix community support, so I have been trying to help maintain them, as well.)
