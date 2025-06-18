From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Wed, 18 Jun 2025 17:27:50 +0000
Message-ID: <417804.c2985136910@nixpkgs.nixlore.dev>
In-Reply-To: <417804@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#issuecomment-2985136910
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is what we want. Without being sure, I assume we actually want most of the binaries to be in the default output. This way you wouldn't get any of the binaries if you just pull in the package, right

Maybe we could introduce a new scriptBin that includes just the scripts as an alternative solution.
