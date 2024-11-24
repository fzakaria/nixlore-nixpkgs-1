From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mission-center
Date: Sun, 24 Nov 2024 23:25:17 +0000
Message-ID: <358757.c2496322133@nixpkgs.nixlore.dev>
In-Reply-To: <358757@nixpkgs.nixlore.dev>
References: <358757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358757#issuecomment-2496322133
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on `master`. The issue is that the `nixos-unstable` channel is lagging a bit further than usual.
Let's just wait for the fix to land there.

https://nixpkgs-tracker.ocfox.me/?pr=357219
