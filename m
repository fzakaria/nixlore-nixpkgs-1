From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_{8,9,10}: add updateScript; pnpm_10: 10.6.3 -> 10.6.5
Date: Wed, 19 Mar 2025 20:04:34 +0000
Message-ID: <390687.c2737970399@nixpkgs.nixlore.dev>
In-Reply-To: <390687@nixpkgs.nixlore.dev>
References: <390687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390687#issuecomment-2737970399
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the pname change as suggested by @SuperSandro2000. I also reverted the pure nix-shell to accommodate proxies and other impurities.

Also updated to pnpm 10.6.5
