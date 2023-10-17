From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] separateDebugInfo: use CARGO_BUILD_RUSTFLAGS
Date: Tue, 17 Oct 2023 22:29:47 +0000
Message-ID: <261727.c1767292745@nixpkgs.nixlore.dev>
In-Reply-To: <261727@nixpkgs.nixlore.dev>
References: <261727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261727#issuecomment-1767292745
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are four mutually exclusive sources of extra flags. They are checked in order, with the first one being used:
> - CARGO_ENCODED_RUSTFLAGS environment variable.
> - RUSTFLAGS environment variable.
> - All matching target.<triple>.rustflags and target.<cfg>.rustflags config entries joined together.
> - build.rustflags config value.

Actually, I guess this _sort of_ implies that `CARGO_BUILD_RUSTFLAGS` is not one of the mutually exclusive ways to specify rustflags.
