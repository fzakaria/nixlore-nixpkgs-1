From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 29 Apr 2025 00:08:11 +0000
Message-ID: <402399.r2801396936@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#pullrequestreview-2801396936
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would it suddenly stop working? Is `makeBinaryWrapper` broken? Does it work with `makeShellWrapper`?

And, could we also add a test for this?
