From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: add TLS ALPN challenge
Date: Mon, 05 May 2025 15:16:52 +0000
Message-ID: <340136.c2851338897@nixpkgs.nixlore.dev>
In-Reply-To: <340136@nixpkgs.nixlore.dev>
References: <340136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340136#issuecomment-2851338897
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to rebase onto master - Not manually (no chance), not with several versions of manually applying `nix-shell --run 'treefmt <prfiles>'`, not with the `nixfmt` merge driver (choked on some syntax problem), but with the help of [`mergiraf`](https://mergiraf.org), which didn't break a sweat. Invaluable tool! ✨
