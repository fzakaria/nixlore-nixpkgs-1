From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [v2] rust: Write to .cargo/config.toml instead of .cargo/config
Date: Wed, 04 Sep 2024 14:50:03 +0000
Message-ID: <331167.c2329278111@nixpkgs.nixlore.dev>
In-Reply-To: <331167@nixpkgs.nixlore.dev>
References: <331167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331167#issuecomment-2329278111
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From discussion on Matrix I think we decided that we don’t need to support 5+ year old compilers in Nixpkgs.

Fair enough. And if there would be a package that could absolutely not be built on a newer rust, they could create the symlink in their derivation anyways.
