From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: turn auth_request off for ACME challenge
Date: Mon, 05 Feb 2024 11:33:30 +0000
Message-ID: <286454.r1862492263@nixpkgs.nixlore.dev>
In-Reply-To: <286454@nixpkgs.nixlore.dev>
References: <286454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286454#pullrequestreview-1862492263
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! I don't use a HTTP challenge for any of my vhosts guarded by tailscale-nginx-auth, so I didn't think of that.

Reviewed-by: phaer <phaer@users.noreply.github.com>
