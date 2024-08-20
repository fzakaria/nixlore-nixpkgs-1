From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Tue, 20 Aug 2024 11:19:13 +0000
Message-ID: <335579.c2298611050@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2298611050
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, as a reviewer, I don't like how it's harder to validate which patches get applied. I _like_ that I can be assured that adding a patch means I get a cue in the `.nix` file.
> 
> Adding a patch file and "magically" having it be applied feels not great to me.
> 
> Maybe my intuition is off here. I'd love to here from others.

I agree with that.

I can't find a better solution to support those `series` files, though.

It really comes down to this I guess:

> One thing this change lets us do that might be cool is adding an entire Debian package’s patches directory to patches, series and all. But on the other hand, who knows if we actually want to encourage that.

I'm not sure.
