From: "rytswd" <rytswd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 22:50:38 +0000
Message-ID: <357444.c2495678819@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#issuecomment-2495678819
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer, @steeleduncan -- regarding your points:

> By the way, it probably makes sense to
> 
> - remove the various TODOs and comments in the derivation
> - specify platforms in the meta? (I don't know if this is common for go derivations)

I kept the TODO items as those are something we should handle for proper feature parity (it may be a stretch to call this a feature, but nonetheless a difference from the official binary).
As to the platform, this should work on both nixos and darwin, so I suppose this can be left as is.
