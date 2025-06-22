From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/waydroid: allow override waydroid, adopt
Date: Sun, 22 Jun 2025 14:15:21 +0000
Message-ID: <418875.c2994239206@nixpkgs.nixlore.dev>
In-Reply-To: <418875@nixpkgs.nixlore.dev>
References: <418875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418875#issuecomment-2994239206
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `ExecStart = "${pkgs.waydroid}/bin/waydroid -w container start";` Shouldn't it use the cfg.package too?
