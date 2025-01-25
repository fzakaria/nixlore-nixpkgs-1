From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Sat, 25 Jan 2025 10:54:25 +0000
Message-ID: <373096.c2613926180@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#issuecomment-2613926180
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, doesn’t seem like a `nix-init` update is going to happen before this is merged.

Did you regenerate the changed `cargoHash`es after rebase (since `useFetchCargoVendor` uses a different scheme)? Sadly a review won’t catch that if you have the previous FODs cached…
