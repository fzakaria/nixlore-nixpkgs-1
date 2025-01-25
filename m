From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Sat, 25 Jan 2025 16:15:26 +0000
Message-ID: <376427.c2614016774@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2614016774
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the CI is broken

Zig 0.11 for Linux is broken on master as well, so it's not caused by the changes of this PR:

- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zig_0_11.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.zig_0_11.aarch64-linux
