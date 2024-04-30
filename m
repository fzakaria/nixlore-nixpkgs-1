From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Tue, 30 Apr 2024 08:18:26 +0000
Message-ID: <307731.c2084680552@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2084680552
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So by reverting we are forcing everyone to reboot again, if I understand this correct?

Yes. I guess there is no other way, since the systemd team has the final say on whether https://github.com/NixOS/nixpkgs/commit/e827697fd3435b458a759ef0b92de7f26624b910 will be in 24.05, and the proposal to [revert on release-24.05 instead of master](https://github.com/NixOS/nixpkgs/pull/305273#issuecomment-2067158830) was rejected.
