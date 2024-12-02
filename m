From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Mon, 02 Dec 2024 17:39:34 +0000
Message-ID: <355271.c2512255878@nixpkgs.nixlore.dev>
In-Reply-To: <355271@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#issuecomment-2512255878
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased. now we see only the `trace: evaluation warning: CUDA versions older than 12.0 will be removed in Nixpkgs 25.05; see the 24.11 release notes for more information` warning repeated nine times, which is 86 fewer warnings than current `master`.
