From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sun, 02 Aug 2026 15:34:47 +0000
Message-ID: <406725.c5158909646@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-5158909646
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, update on meshnet:

- Presently I can send files to another peer on the network but I cannot receive files. I've started a [separate PR to facilitate debugging](https://github.com/different-error/nixpkgs/pull/2).
- I've started an [issue upstream pertaining to new features necessary for nixos support](https://github.com/NordSecurity/nordvpn-linux/issues/1648) and have a few PRs open upstream.
- I've opened #547437 with further hardening of the nixos/nordvpn service.

Thanks to @andersonjoseph and @dimkNevidimk for the initial groundwork on meshnet!
