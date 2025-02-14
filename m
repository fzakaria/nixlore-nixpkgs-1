From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Fri, 14 Feb 2025 02:20:40 +0000
Message-ID: <377863.rc1955468512@nixpkgs.nixlore.dev>
In-Reply-To: <377863.rc1955463488@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.rc1955463488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1955468512
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/midori-unwrapped/package.nix b/pkgs/by-name/mi/midori-unwrapped/package.nix

I mentioned it in the commit message and PR description. It's a derivation that uses the same wrapper, so when I ran nixpkgs-review, I noticed it's broken and disabled it so that it doesn't flash red in results. Perhaps I should spin this change out from the main commit here? Let me know if this would be preferable.
