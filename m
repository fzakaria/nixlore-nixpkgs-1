From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Sat, 11 Jan 2025 18:57:12 +0000
Message-ID: <372216.c2585376171@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2585376171
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I 100% get it, but reproducing in a VM seems to prove difficult due to not being able to build my config directly (`sops-nix` conflicts with `build-vm` for example). I can share additional info, but not sure what else might be relevant honestly. Although I realised one bit that may be relevant - I use swayfx not sway in my actual config, i.e. `programs.sway.package = pkgs.swayfx;`

Once I'm at my machine I'll look into the other bits you mentioned. Should I email the email listed in your profile for sharing the coredump?
