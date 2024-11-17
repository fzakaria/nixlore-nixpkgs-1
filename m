From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: revert boot-breaking systemd-boot change"
Date: Sun, 17 Nov 2024 12:44:09 +0000
Message-ID: <356686.c2481252440@nixpkgs.nixlore.dev>
In-Reply-To: <356686@nixpkgs.nixlore.dev>
References: <356686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356686#issuecomment-2481252440
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Gah – so it *was* correct to revert this patch as it would fail to apply, but it turns out that the `systemdMinimal` failure is from *another* patch that isn’t caught by the `systemd` build. So I’ll look into that too…~~

Edit: No, it’s the same patch and it was just a classic Nix tarball TTL issue.
