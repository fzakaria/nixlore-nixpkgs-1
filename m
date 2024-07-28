From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.prison: drop nose dependency
Date: Sun, 28 Jul 2024 22:19:13 +0000
Message-ID: <330700.r2203600160@nixpkgs.nixlore.dev>
In-Reply-To: <330700@nixpkgs.nixlore.dev>
References: <330700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330700#pullrequestreview-2203600160
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330700` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python312Packages.flask-appbuilder
- python312Packages.flask-appbuilder.dist

  5 packages built:

- nixpkgs-manual
- python311Packages.prison
- python311Packages.prison.dist
- python312Packages.prison
- python312Packages.prison.dist

The only in‐tree user is currently marked broken because of SQLAlchemy and https://github.com/dpgaspar/Flask-AppBuilder/pull/2241 seems stalled, but hopefully that will change at some point.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
