From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] release: forbid use of `lib.fileset` in Nixpkgs
Date: Wed, 08 Apr 2026 02:46:31 +0000
Message-ID: <369694.c4203458969@nixpkgs.nixlore.dev>
In-Reply-To: <369694@nixpkgs.nixlore.dev>
References: <369694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369694#issuecomment-4203458969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe both Nix and Lix have released independent fixes, but the semantics of this stuff are inherently a bit weird, and I’m not sure they give consistent results; I don’t think anyone has checked. Our baseline for support is 2.18, so we would have to do some kind of feature detection for the fix, I suppose. Not sure whether it’s worth avoiding an extra `src` directory in some packages or not.
