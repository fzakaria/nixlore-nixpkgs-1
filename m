From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: 0.18.8 -> 0.20.0
Date: Fri, 03 May 2024 14:50:42 +0000
Message-ID: <308742.c2093177179@nixpkgs.nixlore.dev>
In-Reply-To: <308742@nixpkgs.nixlore.dev>
References: <308742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308742#issuecomment-2093177179
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.20 contains a breaking change, according to the upstream [changelog]:
> This changes the default behavior of minification to always off. It also drops the --no-minification argument in favor of a --minify <value> option.

Running `nixpkgs-review` to check this does not break any builds

[changelog]: https://github.com/trunk-rs/trunk/releases/tag/v0.20.0
