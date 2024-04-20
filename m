From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Sat, 20 Apr 2024 04:25:18 +0000
Message-ID: <286125.c2067546230@nixpkgs.nixlore.dev>
In-Reply-To: <286125@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#issuecomment-2067546230
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 286125` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.nanobind
- python312Packages.nanobind.dist

  2 packages built:

- python311Packages.nanobind
- python311Packages.nanobind.dist

but now python312Packages.nanobind fails because python312Packages.tensorflow fails to build

I think, this should be good to merge
