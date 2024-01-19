From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 17:14:34 +0000
Message-ID: <281814.c1900790183@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#issuecomment-1900790183
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no bsync installed on my system

I think that would be `-p`. `-A` is supposed to pick it up and build it from `default.nix` in the current working directory, much like `nix-build -A`. There is a `default.nix` in the root of nixpkgs that should expose the package.
