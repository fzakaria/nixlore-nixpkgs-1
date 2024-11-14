From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: update to new minor versions
Date: Thu, 14 Nov 2024 21:00:10 +0000
Message-ID: <355965.c2477399768@nixpkgs.nixlore.dev>
In-Reply-To: <355965@nixpkgs.nixlore.dev>
References: <355965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355965#issuecomment-2477399768
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though there are 574 rebuilds here, I think this should good to go into master, because it's unlikely that anyone uses all postgresql versions and then all extensions, too. So the actual number of rebuilds for anyone tracking master would be much lower.

Does that make sense? Or is the number of rebuilds allowed into master limited for a different reason?
