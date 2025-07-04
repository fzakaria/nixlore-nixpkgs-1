From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 14:50:29 +0000
Message-ID: <419116.c3036575299@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#issuecomment-3036575299
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @znaniye we never got a response from the maintainer (@otavio). Would you be interested in adding yourself as a second maintainer, since this is such a big change?

I spoke directly to him, so I didn't post here. That's totally my fault.

> Does `renode-bin` exist only because `renode` is marked insecure?

I wanted to provide the pre-built binaries because they serve as a baseline for feature comparison. Also, to ensure that the features are equivalent.
 
> Even if we can't get that to work, there are still ways to reduce the duplicate code, for example by making a function in a `common.nix` and calling it from both packages.

I totally agree that we should try to reduce duplicated code. Also, I wanted to have the binary unstable version because it is updated very often and has been the most commonly used version so far.
