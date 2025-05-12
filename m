From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Mon, 12 May 2025 14:51:19 +0000
Message-ID: <402198.c2872886319@nixpkgs.nixlore.dev>
In-Reply-To: <402198@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#issuecomment-2872886319
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully that doesn't delay this PR too long from now since I'd like to be able to use an LLVM kernel in my config without weird workarounds to effectively do this PR.

So, this will get queued into the next batch of kernel changes to be merged with a kernel update anyways.
On top of that, these are two commits with a smallish amount of lines changed, so it'd easier for you anyways to just cherry pick this onto a tracking branch in your fork?
