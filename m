From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Wed, 14 Feb 2024 03:11:49 +0000
Message-ID: <287236.c1943019426@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-1943019426
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This polkit rule is required when running netbird daemon as unprivileged user with systemd-resolved as dns:

great catch, i completely missed it when copying my configs https://github.com/nazarewk-iac/nix-configs/commit/eaba33c906d26ef01a2b2cd5686ec8c2f8aeaca2#diff-2e9b46dc688a39f84859f3f7e750ffa4290c4eaf8a07f5e531cbb9afb1ab040bL182
