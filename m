From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-desktop-nightly: added package
Date: Sun, 11 Feb 2024 14:15:06 +0000
Message-ID: <285179.c1937766900@nixpkgs.nixlore.dev>
In-Reply-To: <285179@nixpkgs.nixlore.dev>
References: <285179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285179#issuecomment-1937766900
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

element desktop does regular releases, not sure we want a nightly package there since it wont scale for nixpkgs. Maybe provide a nightly flake instead. 
Also how do you reference the package ? I dont see an attrname in all-packages.nix
