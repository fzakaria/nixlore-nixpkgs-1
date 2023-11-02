From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: add `mainProgram`
Date: Thu, 02 Nov 2023 16:23:33 +0000
Message-ID: <264970.r1710741019@nixpkgs.nixlore.dev>
In-Reply-To: <264970@nixpkgs.nixlore.dev>
References: <264970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264970#pullrequestreview-1710741019
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, not sure if this should be set; without specifying `meta.mainProgram`, the options are something like

* `nix-shell -p handbrake --run ghb`
* `nix shell nixpkgs#handbrake -c ghb`
