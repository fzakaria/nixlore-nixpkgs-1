From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: claws-mail
Date: Wed, 12 Mar 2025 17:44:26 +0000
Message-ID: <389267.c2718651894@nixpkgs.nixlore.dev>
In-Reply-To: <389267@nixpkgs.nixlore.dev>
References: <389267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389267#issuecomment-2718651894
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that in libetpan's output `lib/libetpan.la` the wrong reference to `libstdc++.la` is present: `/nix/store/6kbrc4ca98srlfpgyaayl2q9zpg1gys6-gcc-14-20241116-lib/lib/../lib64/libstdc++.la`. Not sure what caused this.
