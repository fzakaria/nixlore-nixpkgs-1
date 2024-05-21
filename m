From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.limits: 3.10.1 -> 3.12.0
Date: Tue, 21 May 2024 23:55:13 +0000
Message-ID: <313505.c2123609367@nixpkgs.nixlore.dev>
In-Reply-To: <313505@nixpkgs.nixlore.dev>
References: <313505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313505#issuecomment-2123609367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313505` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- irrd
- irrd.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist

  6 packages failed to build:

- python312Packages.flask-limiter
- python312Packages.flask-limiter.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist

  16 packages built:

- calibre-web
- calibre-web.dist
- fit-trackee
- fit-trackee.dist
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- python311Packages.flask-limiter
- python311Packages.flask-limiter.dist
- python311Packages.limits
- python311Packages.limits.dist
- python311Packages.slowapi
- python311Packages.slowapi.dist
- theharvester
- theharvester.dist
