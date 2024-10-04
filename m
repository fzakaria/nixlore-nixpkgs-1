From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 18:47:20 +0000
Message-ID: <346392.c2394366674@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2394366674
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> He also says to build as much as possible.

Though I want to provide users with as much of a fully batteries-included experience as possible, I'm not opposed to cutting down the libraries provided by the acl2 package in nixpkgs, if that's deemed to better adhere to nixpkgs practices. I'll defer to @7c6f434c in this regard since he's much more active in the Nix community than I am and has a better grasp on this.

But let's not forget, this suggestion of cutting down the included books is completely orthogonal to the build failure. @tani suggested it as one possible way to address the build failure, but there are several other less drastic ways to fix the failure, which I listed [above](https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2394070787). I think @tani perhaps didn't realize this when he first opened the issue because he wasn't aware that this package has been built successfully on SBCL 2.3.0 as recently as a couple of months ago. The package is not fundamentally broken because of the large number of certified books; it just has a bug when combined with newer SBCL versions.

Let's keep this discussion focused on fixing the build failure since that is after all the title of the issue, "Build failure: acl2". We can discuss reworking the structure of the package in a different ticket if necessary.
