From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Sat, 18 Jan 2025 14:38:25 +0000
Message-ID: <372943.c2599743127@nixpkgs.nixlore.dev>
In-Reply-To: <372943@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#issuecomment-2599743127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've used `nix-update-script` instead of `gitUpdater`

This is fine of course.
As this is a "simple" derivation (no `cargoHash` or similar), using `gitUpdater` is enough and preferred in this case.
Not necessarily a blocker though.
