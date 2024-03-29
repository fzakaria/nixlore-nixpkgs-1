From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Fri, 29 Mar 2024 11:52:21 +0000
Message-ID: <299969.c2027148630@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2027148630
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may also be a hash mismatch if, on a case-insensitive system, `unpackFile` is not deterministic between `$out/src/opendirectory` and `$out/src/OpenDirectory`. Keeping just the part that merges the two directories does not prevent this.
