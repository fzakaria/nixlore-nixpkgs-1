From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Wed, 21 Aug 2024 12:06:15 +0000
Message-ID: <336082.c2301890202@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2301890202
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other thing to note is that the current behaviour is okay as long as we fall back to checking the attribute itself.
But whether we quote or not can turn into a footgun, and I would guess that's part of why it wasn't implemented as such originally.
