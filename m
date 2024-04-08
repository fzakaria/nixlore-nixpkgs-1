From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: fix build failure
Date: Mon, 08 Apr 2024 02:22:38 +0000
Message-ID: <301013.c2041749822@nixpkgs.nixlore.dev>
In-Reply-To: <301013@nixpkgs.nixlore.dev>
References: <301013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301013#issuecomment-2041749822
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301013` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist

  10 packages failed to build:

- fit-trackee
- fit-trackee.dist
- irrd
- irrd.dist
- python312Packages.flask-limiter
- python312Packages.flask-limiter.dist
- python312Packages.limits
- python312Packages.limits.dist
- python312Packages.slowapi
- python312Packages.slowapi.dist

  14 packages built:

- calibre-web
- calibre-web.dist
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
