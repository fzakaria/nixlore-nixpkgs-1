From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.sway.enable` and `programs.niri.enable` conflict
Date: Wed, 12 Mar 2025 18:32:32 +0000
Message-ID: <372034.c2718766832@nixpkgs.nixlore.dev>
In-Reply-To: <372034@nixpkgs.nixlore.dev>
References: <372034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372034#issuecomment-2718766832
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error tells you the workaround; use `lib.mkForce`.
https://nixos.org/manual/nixos/stable/#sec-option-definitions-setting-priorities
