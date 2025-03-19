From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julec: 0.1.3 -> 0.1.5
Date: Wed, 19 Mar 2025 18:44:10 +0000
Message-ID: <391345.c2737681759@nixpkgs.nixlore.dev>
In-Reply-To: <391345@nixpkgs.nixlore.dev>
References: <391345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391345#issuecomment-2737681759
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `clangStdenv` instead of `stdenv`, that gets your clang desires sorted.

Since it's not bit-for-bit identical, and is a self-hosted compiler, it seems best to me to have the `julec` that everyone downloads be the self-hosted version, not the bootstrap one.
