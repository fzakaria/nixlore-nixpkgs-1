From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: use GNU bintools for extractCmd
Date: Tue, 10 Jun 2025 01:53:46 +0000
Message-ID: <379014.c2957464677@nixpkgs.nixlore.dev>
In-Reply-To: <379014@nixpkgs.nixlore.dev>
References: <379014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379014#issuecomment-2957464677
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I am not sure if @reckenrode's comment is supportive or not. Seems like there was an intent to block GNU bintools but it wasn't successful? I haven't noticed any issues with this PR on my side, but perhaps I'm missing something. While we could do the `llvm-otool` version as suggested, I am not sure we should since it would mean having two separate implementations depending on the platform.
