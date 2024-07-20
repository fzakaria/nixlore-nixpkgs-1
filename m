From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blaze: darwin support
Date: Sat, 20 Jul 2024 19:39:37 +0000
Message-ID: <322251.c2241272460@nixpkgs.nixlore.dev>
In-Reply-To: <322251@nixpkgs.nixlore.dev>
References: <322251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322251#issuecomment-2241272460
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone have any interest in a treewide sweep where we set `platforms.linux = platforms.unix` and migrate everything that builds on Darwin and doesn’t seem to be an obvious error? I run into overly‐conservative platform specifiers a lot and it’s a non‐trivial (but trivial) factor holding back macOS package availability.
