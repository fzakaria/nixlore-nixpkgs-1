From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Mon, 05 Feb 2024 06:51:46 +0000
Message-ID: <277220.c1926332620@nixpkgs.nixlore.dev>
In-Reply-To: <277220@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#issuecomment-1926332620
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought using `mdDoc` was a no-op as documentation now uses markdown by default?

Correct, since d36f950d405369abca5144b14a201bc25c4a080a (#237557) which was merged in June 2023:
https://github.com/NixOS/nixpkgs/blob/0a254180b4cad6be45aa46dce896bdb8db5d2930/lib/options.nix#L384-L387

Any uses of `mdDoc` can be removed.
