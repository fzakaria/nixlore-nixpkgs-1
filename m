From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-ovh: init at 0.0.2
Date: Tue, 29 Apr 2025 13:30:18 +0000
Message-ID: <391397.rc2066426129@nixpkgs.nixlore.dev>
In-Reply-To: <391397.patch.4673fef1ea55@nixpkgs.nixlore.dev>
References: <391397@nixpkgs.nixlore.dev> <391397.patch.4673fef1ea55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391397#discussion_r2066426129
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Drop this change and rebase, octodns supports autocalling its providers since #402602.
