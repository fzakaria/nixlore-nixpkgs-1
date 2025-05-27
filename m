From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 20:08:18 +0000
Message-ID: <399266.c2913886312@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2913886312
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkEnableOption` formats the description as "Whether to enable ${name}.", so the `enable` option doesn't need a full stop.

I've changed `openFirewall` to use `mkOption` as I don't think the description formatting from `mkEnableOption` makes sense for this option (and it seems `openFirewall = (lib\.)?mkOption` is more common than `openFirewall = (lib\.)?mkEnableOption` in `nixos/modules`).
