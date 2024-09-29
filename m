From: "aswan89" <aswan89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] nixos/regreet: Unclear NixOS rebuild failure wiith `regreetd` package.
Date: Sun, 29 Sep 2024 18:26:10 +0000
Message-ID: <344915.c2381453346@nixpkgs.nixlore.dev>
In-Reply-To: <344915@nixpkgs.nixlore.dev>
References: <344915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344915#issuecomment-2381453346
X-GitHub-Login: aswan89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shymega If you are using stylix it looks like your problem is being caused by the interaction of nixpkgs updates and stylix's inclusion of said updates: https://github.com/danth/stylix/issues/577
