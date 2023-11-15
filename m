From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.mathcomp: 1.17.0 -> 1.18.0
Date: Wed, 15 Nov 2023 11:05:17 +0000
Message-ID: <265046.c1812296723@nixpkgs.nixlore.dev>
In-Reply-To: <265046@nixpkgs.nixlore.dev>
References: <265046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265046#issuecomment-1812296723
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl indeed, thanks, done (and successfully tested there https://github.com/coq-community/coq-nix-toolbox/pull/177 )
Unfortunately, this means we have to give up MC 1.18 (and remains on 1.17) on Coq 8.16 but I guess it's a reasonnable trade-offf.
