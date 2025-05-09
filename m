From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Fri, 09 May 2025 17:28:26 +0000
Message-ID: <405651.c2867361074@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2867361074
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do those rules actually work? I don't think you can split udev rules over multiple lines like this, every line will be interpreted as an individual rule. I think you should just put each rule on a single line.
You can always split them in nix, but concatenate them so that they are a single line each in the resulting udev rules file.
