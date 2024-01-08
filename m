From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 08 Jan 2024 11:26:28 +0000
Message-ID: <278050.c1880821909@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1880821909
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>using your code the build failed for me locally (aarch64-darwin, sandboxed). 😔

Uh, I think it would be easier to disable checks on Darwin, https://github.com/tie-infra/nix-config/commit/b94250d93effd60d1832cfff2b06e1d36b3f4f6b
Builds fine for me on `aarch64-darwin` after this change.
