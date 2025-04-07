From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mattermost: 9.11.11 -> 10.5.2; use formats.json; squash systemd-tmpfiles warning
Date: Mon, 07 Apr 2025 01:14:23 +0000
Message-ID: <376838.c2781798713@nixpkgs.nixlore.dev>
In-Reply-To: <376838@nixpkgs.nixlore.dev>
References: <376838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376838#issuecomment-2781798713
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.mattermost` looks good and `nix-build -A mattermost.withTests` is currently finishing. Made the huge test suite not the default derivation as we stabilize unstable. It was useful for a while. :-)
