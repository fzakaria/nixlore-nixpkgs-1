From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 24.3.1
Date: Fri, 20 Sep 2024 05:59:51 +0000
Message-ID: <342794.c2362891124@nixpkgs.nixlore.dev>
In-Reply-To: <342794@nixpkgs.nixlore.dev>
References: <342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342794#issuecomment-2362891124
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet another weird-ish failure mode: libgbm uses common.nix from Mesa, so it can't really go into by-name. I'm not sure if that's viable to detect statically though.
