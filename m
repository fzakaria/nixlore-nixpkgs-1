From: "soanvig" <soanvig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.1.17 -> 0.2.3
Date: Wed, 15 Jan 2025 09:10:31 +0000
Message-ID: <359621.c2592051629@nixpkgs.nixlore.dev>
In-Reply-To: <359621@nixpkgs.nixlore.dev>
References: <359621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359621#issuecomment-2592051629
X-GitHub-Login: soanvig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rio 0.2.3 requires Rust 1.84 and that's why the build fails: https://logs.ofborg.org/?key=nixos/nixpkgs.359621&attempt_id=5b3f6784-0ab6-4564-87e2-1c459244839f
