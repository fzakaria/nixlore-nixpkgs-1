From: "lewisakura" <lewisakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: 0.4.4 -> 1.5.0
Date: Tue, 16 Jan 2024 16:20:27 +0000
Message-ID: <281256.c1894074664@nixpkgs.nixlore.dev>
In-Reply-To: <281256@nixpkgs.nixlore.dev>
References: <281256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281256#issuecomment-1894074664
X-GitHub-Login: lewisakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vesktop 1.5.0 is a breaking change (hence the new versioning scheme) and this package does not work as is. these no longer work:

https://github.com/NixOS/nixpkgs/blob/2a2273f1e30c9ff1a40f932da79c2d60b860c359/pkgs/by-name/ve/vesktop/package.nix#L125-L144
https://github.com/NixOS/nixpkgs/blob/2a2273f1e30c9ff1a40f932da79c2d60b860c359/pkgs/by-name/ve/vesktop/package.nix#L146-L157
https://github.com/NixOS/nixpkgs/blob/2a2273f1e30c9ff1a40f932da79c2d60b860c359/pkgs/by-name/ve/vesktop/package.nix#L169

the `VencordDesktop` name was fully dropped this version so it should just be changed to `Vesktop`
