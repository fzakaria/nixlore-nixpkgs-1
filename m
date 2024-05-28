From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Tue, 28 May 2024 21:35:09 +0000
Message-ID: <314845.c2136148579@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2136148579
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if you'd like to generalize this, we could add a `stdenv` adapter to link against `musl` to `pkgs/stdenv/adapters.nix`, instead of the `useMusl` flag. Not sure how that would look like, just throwing it out there as it seems like it's unclear how we want to solve this right now.
