From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix cross compilation
Date: Mon, 02 Dec 2024 20:28:27 +0000
Message-ID: <361195.c2512743552@nixpkgs.nixlore.dev>
In-Reply-To: <361195@nixpkgs.nixlore.dev>
References: <361195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361195#issuecomment-2512743552
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#360359 seems to have only fixed one of the multiple issues. It talks about `arduino-cli`, so I guess neither the `pkgsi686Linux` nor the `glib-compile-schemas` issue was exposed by that.
