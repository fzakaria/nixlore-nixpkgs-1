From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Fri, 21 Mar 2025 19:38:28 +0000
Message-ID: <332358.c2744286895@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2744286895
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I notice is that modules aren't really installed :/

Starting Rack with a dedicated user folder, e.g.
```
/usr/bin/env RACK_USER_DIR=$HOME/tmp/vcv/user open ./result/Applications/VCV\ Rack\ 2\ Free.app
```
downloads the `.vcvplugin` and unpacks it properly into `plugins-mac-arm64` upon the next restart, but Rack somehow does not see the module as having been installed…
