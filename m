From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.3.3 -> 2.3.5
Date: Sat, 31 May 2025 07:10:45 +0000
Message-ID: <412519.c2924556218@nixpkgs.nixlore.dev>
In-Reply-To: <412519@nixpkgs.nixlore.dev>
References: <412519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412519#issuecomment-2924556218
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `librusty_v8` also needs an update: https://github.com/denoland/deno/blob/v2.3.5/Cargo.lock#L9266

Running the update script should take care of that.
