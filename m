From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Wed, 05 Mar 2025 04:02:00 +0000
Message-ID: <385790.c2699746537@nixpkgs.nixlore.dev>
In-Reply-To: <385790@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#issuecomment-2699746537
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an argument that makes it easier to override the soundfont if one desires:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -I 'nixpkgs=./.' --expr 'with import <nixpkgs> {}; openttd.override {soundfont-fluid = soundfont-arachno; soundfont-name = "arachno" ;}'
```
