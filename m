From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 19:24:08 +0000
Message-ID: <392710.c2988968812@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2988968812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just have one last concern: upstream now has a `make` crate which [handles the build process](https://github.com/tensorchord/VectorChord/blob/0.4.2/crates/make/src/main.rs). However, we're using `buildPgrxExtension`, which afaik is not compatible with this (upstream's code already sort of handles what `buildPgrxExtension` does I believe). Should we keep using `buildPgrxExtension`,

I think it's fine to keep using `buildPgrxExtension`. It doesn't look like we have to bend over backwards to make it work, in fact it looks quite straight forward.. so good for us, I guess?
