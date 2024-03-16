From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.clustershell: normalize pname
Date: Sat, 16 Mar 2024 21:56:12 +0000
Message-ID: <296000.c2002150585@nixpkgs.nixlore.dev>
In-Reply-To: <296000@nixpkgs.nixlore.dev>
References: <296000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296000#issuecomment-2002150585
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lolbinarycat the identifier is defined here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L2242

the `pname` string will be used for the derivation name
