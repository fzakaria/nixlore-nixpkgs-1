From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilex: init at 2.530
Date: Sat, 27 Jul 2024 02:20:17 +0000
Message-ID: <330307.c2253712855@nixpkgs.nixlore.dev>
In-Reply-To: <330307@nixpkgs.nixlore.dev>
References: <330307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330307#issuecomment-2253712855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're in a transition phase where all new packages (using `pkgs.callPackage`) have to go to `pkgs/by-name`, but most existing ones are still not moved there (but will be eventually) :)
