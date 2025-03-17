From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 17 Mar 2025 14:08:08 +0000
Message-ID: <374771.c2729649210@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2729649210
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `hwdata` still needed in `buildInputs` if it's in `nativeBuildInputs`?

Yes, `lact-daemon/src/server/handler.rs` uses it. I got it to run too but can't get the new AMD tests to pass. Haven't tried upgrading `hwdata` yet though. Maybe that will do the trick.
