From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager[1307]: <warn> [1710263657.2248] dns-mgr: init: ns mode 'unbound' was removed. Update your configuration
Date: Wed, 13 Mar 2024 07:29:11 +0000
Message-ID: <295369.c1993724573@nixpkgs.nixlore.dev>
In-Reply-To: <295369@nixpkgs.nixlore.dev>
References: <295369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295369#issuecomment-1993724573
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped unbound almost a year ago https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/commit/5da17c689be5e66ea2f63dea6f1846625e652998 but I guess no one bothered, I'll drop the unbound option.
