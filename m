From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.webassets: drop nose dependency
Date: Sun, 22 Sep 2024 14:05:22 +0000
Message-ID: <334483.r2320862021@nixpkgs.nixlore.dev>
In-Reply-To: <334483@nixpkgs.nixlore.dev>
References: <334483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334483#pullrequestreview-2320862021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 334483` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- octoprint
- octoprint.dist
- pyload-ng
- pyload-ng.dist
- python311Packages.dukpy
- python311Packages.dukpy.dist
- python311Packages.flask-assets
- python311Packages.flask-assets.dist
- python312Packages.dukpy
- python312Packages.dukpy.dist
- python312Packages.flask-assets
- python312Packages.flask-assets.dist

  4 packages built:

- python311Packages.webassets
- python311Packages.webassets.dist
- python312Packages.webassets
- python312Packages.webassets.dist
```
substituteStream() in derivation python3.12-flask-assets-2.1.0: ERROR: pattern static_path= doesn't match anything in file 'tests/test_integration.py'
```
