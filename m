From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaaaxy: 1.6.0 -> 1.6.64
Date: Thu, 27 Mar 2025 13:32:55 +0000
Message-ID: <393420.r2721484063@nixpkgs.nixlore.dev>
In-Reply-To: <393420@nixpkgs.nixlore.dev>
References: <393420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393420#pullrequestreview-2721484063
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I also tested this on my x86 laptop and it runs fine.

After running the build twice (`nix-build -A aaaaxy --check`), it seems to be deterministic now, where the previous version of AAAAXY was not 🎉.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
