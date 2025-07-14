From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/postsrd: settings option, hardening, postfix integration
Date: Mon, 14 Jul 2025 17:04:14 +0000
Message-ID: <424954.r3016958470@nixpkgs.nixlore.dev>
In-Reply-To: <424954@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954#pullrequestreview-3016958470
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this! Sorry for all the nit-y comments. I'm giving you a shipit because I trust you to resolve/ignore them as you see fit. I don't think I saw anything terribly important, but *full disclosure* I completely ignored the systemd hardening stuff, so I'm just trusting you that this is better than the `confinement.enable = true` we were doing before.

I'll deploy this patch to my personal mailserver and report back.

Reviewed-by: jfly <jfly@users.noreply.github.com>
