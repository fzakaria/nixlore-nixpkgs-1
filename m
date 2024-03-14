From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Thu, 14 Mar 2024 05:34:05 +0000
Message-ID: <291462.c1996562085@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1996562085
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mihaimaruseac hey, i found what was wrong,
the issue is with shell that nixpkgs-review produces, otherwise magika works for me in python 3.11

currently nix ci only runs builds for python 3.11 and 3.12, support for other versions is nice, but not necessary
