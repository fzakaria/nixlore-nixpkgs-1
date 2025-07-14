From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.8.1 -> 2025.12.1
Date: Mon, 14 Jul 2025 14:47:33 +0000
Message-ID: <424153.c3069886507@nixpkgs.nixlore.dev>
In-Reply-To: <424153@nixpkgs.nixlore.dev>
References: <424153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424153#issuecomment-3069886507
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @niklaskorz for fixing and merging this!
> 
> As a heads up, this package will need to be manually fixed again for the next Slang release, due to [shader-slang/slang#7577](https://github.com/shader-slang/slang/pull/7577) (the build still succeeds on the previous commit [shader-slang/slang@00746bf](https://github.com/shader-slang/slang/commit/00746bf09047cdf01c19dac513a532bcf3ed3ea3)).
> 
> I'm wondering whether it would make sense to try to upstream any of this into the Slang repo; also cc @expipiplus1 who maintains [her own Slang `flake.nix`](https://github.com/expipiplus1/slang/blob/30c245e2bfb74bb52a5f60246cc7a0c0ecee3380/flake.nix) but has limited bandwidth at the moment.

Yeah we should definitely upstream these patches, they are breaking too often to maintain them in nixpkgs I'm afraid.
