From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.slowapi: 0.1.8 -> 0.1.9
Date: Mon, 12 Feb 2024 10:51:23 +0000
Message-ID: <287965.c1938442686@nixpkgs.nixlore.dev>
In-Reply-To: <287965@nixpkgs.nixlore.dev>
References: <287965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287965#issuecomment-1938442686
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287965` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- apache-airflow
- apache-airflow.dist
- irrd
- irrd.dist
- libretranslate (python311Packages.libretranslate)
- libretranslate.dist (python311Packages.libretranslate.dist)
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python312Packages.flask-limiter
- python312Packages.flask-limiter.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist

  18 packages built:

- calibre-web
- calibre-web.dist
- fit-trackee
- fit-trackee.dist
- octoprint
- octoprint.dist
- python311Packages.aetcd
- python311Packages.aetcd.dist
- python311Packages.flask-limiter
- python311Packages.flask-limiter.dist
- python311Packages.limits
- python311Packages.limits.dist
- python311Packages.slowapi
- python311Packages.slowapi.dist
- python312Packages.aetcd
- python312Packages.aetcd.dist
- theharvester
- theharvester.dist
