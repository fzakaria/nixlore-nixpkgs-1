From: "fflores97" <fflores97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: os-prober: Segmentation fault during nixos-rebuild switch
Date: Mon, 24 Mar 2025 20:32:03 +0000
Message-ID: <391308.c2749325751@nixpkgs.nixlore.dev>
In-Reply-To: <391308@nixpkgs.nixlore.dev>
References: <391308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391308#issuecomment-2749325751
X-GitHub-Login: fflores97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Been having this issue as well, just tried out #392480 as an overlay and can confirm the segfault is gone. Have to love NixOS for this kind of reliability!
