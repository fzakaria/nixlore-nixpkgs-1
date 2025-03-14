From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: option to disable fprint if laptop lid is closed
Date: Fri, 14 Mar 2025 02:17:37 +0000
Message-ID: <342676.c2723167261@nixpkgs.nixlore.dev>
In-Reply-To: <342676@nixpkgs.nixlore.dev>
References: <342676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342676#issuecomment-2723167261
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated my PR/branch, new configuration options (`services.fprintd.lid.authSkipLidClose` and `services.fprintd.lid.path`) are visible in this diff:

https://github.com/heywoodlh/nixos-configs/commit/dfc6cc6cb799cb4a225cdc3ff42c20e39e0031c6

Also `services.fprintd.lid.authSkipLidClose` seems like it could be reduced to something more concise so if there's any feedback on a configuration parameter name, I would appreciate it :)
