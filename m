From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge isn't automatically installed to steam
Date: Mon, 16 Dec 2024 16:26:58 +0000
Message-ID: <365497.c2546081910@nixpkgs.nixlore.dev>
In-Reply-To: <365497@nixpkgs.nixlore.dev>
References: <365497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365497#issuecomment-2546081910
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that you have stem added manually to your systemPackages https://gitlab.com/that1communist/dotfiles/-/blob/master/etc/nixos/sys.nix#L124 steam normally uses a wrapper and via said wrapper the proton stuff is injected. I suspect that you are running the non-wrapped steam.
