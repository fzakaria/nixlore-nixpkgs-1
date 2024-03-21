From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Thu, 21 Mar 2024 08:26:08 +0000
Message-ID: <297590.c2011621102@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#issuecomment-2011621102
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this against my setup using torch-bin and the issue persists; do the fixes in torch/default.nix need to be applied to bin.nix?
