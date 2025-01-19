From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: skip some failing tests on darwin
Date: Sun, 19 Jan 2025 01:19:34 +0000
Message-ID: <374697.c2600378009@nixpkgs.nixlore.dev>
In-Reply-To: <374697@nixpkgs.nixlore.dev>
References: <374697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374697#issuecomment-2600378009
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sandbox: no

I think it is because the sandbox is disabled in your environment.
We build with `sandbox = relaxed`.
