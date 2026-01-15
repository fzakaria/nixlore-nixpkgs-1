From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_dbus:_1.14.10_=E2=86=92_1.16.2?=
Date: Thu, 15 Jan 2026 23:12:45 +0000
Message-ID: <386170.c3757324738@nixpkgs.nixlore.dev>
In-Reply-To: <386170@nixpkgs.nixlore.dev>
References: <386170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386170#issuecomment-3757324738
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nice if we could get this merged into current staging. Polkit 127 update (#473068) currently in staging requires dbus 1.15.7 for the new persistent authentication feature to work. We might have to implement some checks in the polkit module to warn the users about this if dbus remains at 1.14.10 in this staging.
