From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: fix proxy_set_header
Date: Thu, 23 May 2024 05:34:52 +0000
Message-ID: <307766.r2072872713@nixpkgs.nixlore.dev>
In-Reply-To: <307766@nixpkgs.nixlore.dev>
References: <307766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307766#pullrequestreview-2072872713
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hit by the issue https://github.com/NixOS/nixpkgs/issues/305266 when upgrading to 24.05 (added the backport flag)
Deployed and tested, works as expected.

Thanks @SuperSandro2000 !

Reviewed-by: lblasc <lblasc@users.noreply.github.com>
