From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Enable IPv6 by default
Date: Mon, 24 Feb 2025 10:52:35 +0000
Message-ID: <361016.rc1967404012@nixpkgs.nixlore.dev>
In-Reply-To: <361016.patch.07e283f2b1e4@nixpkgs.nixlore.dev>
References: <361016@nixpkgs.nixlore.dev> <361016.patch.07e283f2b1e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361016#discussion_r1967404012
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -77,6 +77,8 @@
>  
>  - Cinnamon has been updated to 6.4.
>  
> +- `services.avahi.ipv6` now defaults to true.

How does it interact with `networking.enableIPv6`? Maybe the option should default to `networking.enableIPv6`?
