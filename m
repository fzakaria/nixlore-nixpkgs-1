From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json-logging: fix tests on python312, small cleanup
Date: Wed, 08 May 2024 00:16:05 +0000
Message-ID: <309979.c2099508943@nixpkgs.nixlore.dev>
In-Reply-To: <309979@nixpkgs.nixlore.dev>
References: <309979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309979#issuecomment-2099508943
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309979` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- dyndnsc
- dyndnsc.dist

  4 packages built:

- python311Packages.json-logging
- python311Packages.json-logging.dist
- python312Packages.json-logging
- python312Packages.json-logging.dist
