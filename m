From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Sun, 03 Dec 2023 17:40:35 +0000
Message-ID: <270909.c1837548371@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#issuecomment-1837548371
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to 1.18.0, pg16 now builds successfully on my machine. Also i've tried to bump the pgrx version to 0.11.0 by patching the Cargo.lock, but unfortunately that resulted in a dependency errors that I couldn't solve. So pinned the cargo-pgrx to the upstream version of 0.10.2...
