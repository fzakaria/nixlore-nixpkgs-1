From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 16:22:52 +0000
Message-ID: <339281.c2326943094@nixpkgs.nixlore.dev>
In-Reply-To: <339281@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#issuecomment-2326943094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to make sure that this doesn’t invalidate the existing Cargo hashes in‐tree (i.e., that blanking out a hash still produces the same hash after this PR is applied). See https://github.com/NixOS/nixpkgs/pull/321095.
