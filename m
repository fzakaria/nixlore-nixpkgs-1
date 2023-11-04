From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: disable enableRealtime by default and remove nonworking patch
Date: Sat, 04 Nov 2023 16:39:28 +0000
Message-ID: <265358.c1793491579@nixpkgs.nixlore.dev>
In-Reply-To: <265358@nixpkgs.nixlore.dev>
References: <265358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265358#issuecomment-1793491579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can add the `security.pam.loginLimits` alternative to the description of this option then (like someone said above). I don't think this is the best option, but at least it should be discoverable and clear.

I definitely don't think we should have the security-wrapper based version at all — the PAM approach is definitely better.  Either we introduce a non-Sway-specific option to do the PAM thing, or we just document the PAM thing.  In either case the `programs.sway.enableRealtime` option should be removed.
