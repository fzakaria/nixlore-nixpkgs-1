From: "Wlnfr" <Wlnfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: does not work in 25.05 in plasma6 with a disabled KDE Wallet
Date: Wed, 21 May 2025 15:53:31 +0000
Message-ID: <409134.c2898461543@nixpkgs.nixlore.dev>
In-Reply-To: <409134@nixpkgs.nixlore.dev>
References: <409134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409134#issuecomment-2898461543
X-GitHub-Login: Wlnfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a Kwallet 6.14 [bug](https://bugs.kde.org/show_bug.cgi?id=504014). It's already resolved upstream, so we need to wait for nix maintainers to ship the fix. Until then, `--password-store=basic` is the way.

Notifying maintainers since you didn't.
@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel
