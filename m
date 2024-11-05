From: "boldikoller" <boldikoller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 05 Nov 2024 10:36:41 +0000
Message-ID: <344225.c2456817987@nixpkgs.nixlore.dev>
In-Reply-To: <344225@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#issuecomment-2456817987
X-GitHub-Login: boldikoller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @boldikoller Please run `nix build /path/to/nixpkgs#package-name` to check whether it can pass build.

@Bot-wxt1221 It builds just fine locally. I've tested before with `nix-build /path/to/nixpkgs -A dbvisualizer`, and I get the same result with `nix build /path/to/nixpkgs#dbvisualizer`.

Are you sure the reason ofborg failing is *not* because the license is set to unfree?
