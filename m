From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: add optional support for pipewire driver
Date: Mon, 01 Jul 2024 11:20:58 +0000
Message-ID: <316940.c2199884222@nixpkgs.nixlore.dev>
In-Reply-To: <316940@nixpkgs.nixlore.dev>
References: <316940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316940#issuecomment-2199884222
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `withPipewire` argument configures the package during build time rather than setting a configuration option at runtime. In nixpkgs, packages should not (and likely cannot, though I'm uncertain) depend on NixOS options.
