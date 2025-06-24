From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] {tor,mullvad}-browser: 14.5.3 -> 14.5.4
Date: Tue, 24 Jun 2025 21:36:11 +0000
Message-ID: <419694.c3001961016@nixpkgs.nixlore.dev>
In-Reply-To: <419694@nixpkgs.nixlore.dev>
References: <419694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419694#issuecomment-3001961016
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting segfaults when running this on NixOS 25.05, just like before:
https://github.com/NixOS/nixpkgs/pull/409497#issuecomment-2898857943
https://github.com/NixOS/nixpkgs/pull/412454#pullrequestreview-2882521832

Should work fine on an actual NixOS 24.11 system, but I can't test it right now.
