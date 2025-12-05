From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Fri, 05 Dec 2025 01:27:40 +0000
Message-ID: <333702.c3614946987@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-3614946987
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically if you want to do arbitrary things in a fod you would need to keep track of the references at the Nix-lang level, and use `unsafeDiscardReferences` to break the chain at the FOD-level, then reintroduce them later once used.
