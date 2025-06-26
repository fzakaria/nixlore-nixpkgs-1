From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] nixVersions.nix: 2.24.14 -> 2.24.15, 2.28.2 -> 2.28.4
Date: Thu, 26 Jun 2025 14:49:01 +0000
Message-ID: <420263.c3008766736@nixpkgs.nixlore.dev>
In-Reply-To: <420263@nixpkgs.nixlore.dev>
References: <420263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420263#issuecomment-3008766736
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick check is expected to fail due to the nix-fallback-paths.nix update being for 2.24 instead of 2.28.
