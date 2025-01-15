From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Wed, 15 Jan 2025 17:48:26 +0000
Message-ID: <373494.c2593580218@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2593580218
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why I get this?

@bet4it This PR isn't ready yet.

If you have a current copy of nixpkgs checked out, you can cd into it and run `nix-build -A code-cursor` to get your arm64 build.

Otherwise, watch https://nixpk.gs/pr-tracker.html?pr=373536 and you can use the package once it reaches the `nixpkgs-unstable` branch.

P.S. Did you file a bug on the startup issue you saw? I need the information to figure out if the bug is in the packaging (nixpkgs) or whether it has to be fixed by cursor themselves.
