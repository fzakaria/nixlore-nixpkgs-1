From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 11:41:15 +0000
Message-ID: <413255.c2955544275@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-2955544275
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The paths won't be updated automatically when updating the FEX package though, so we'll still want to fix this by hardcoding the proper paths in the FEX source.

What would be a good way to do this? Is it possible to know and query the final store path of FEX itself and patch its own sources with that? Otherwise, I think I would have to fall back to inferring the location at runtime based on the FEX executable path or similar.
