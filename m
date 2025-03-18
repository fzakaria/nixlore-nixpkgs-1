From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] below: 0.8.1 -> 0.9.0
Date: Tue, 18 Mar 2025 10:58:53 +0000
Message-ID: <390925.c2732704085@nixpkgs.nixlore.dev>
In-Reply-To: <390925@nixpkgs.nixlore.dev>
References: <390925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390925#issuecomment-2732704085
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity: Is there any other indication for a forgotten `cargo.lock` commit other than that the file is old?

They updated their `Cargo.toml` files but didn't update their `Cargo.lock`, so Rust rejects their `Cargo.lock` and refuses to build the package because of a dependency mismatch.
