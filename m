From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: darwin "can't find terminal definition"
Date: Wed, 28 May 2025 20:22:10 +0000
Message-ID: <411867.c2917515017@nixpkgs.nixlore.dev>
In-Reply-To: <411867@nixpkgs.nixlore.dev>
References: <411867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411867#issuecomment-2917515017
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the system-wide terminfo that's supposed to be populated but isn't?
In that case you should probably open an issue in nix-darwin. 
At least on Linux, I am not encountering this issue, using alacritty with fish.
