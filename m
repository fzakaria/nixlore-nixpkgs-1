From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:45:45 +0000
Message-ID: <335579.c2296891166@nixpkgs.nixlore.dev>
In-Reply-To: <335579@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#issuecomment-2296891166
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m ambivalent about the source‐of‐truth thing. It doesn’t feel too different to a Nix file importing another. Being able to use other tools to work with series files might be helpful. One thing this change lets us do that might be cool is adding an entire Debian package’s patches directory to `patches`, `series` and all. But on the other hand, who knows if we actually want to encourage that.
