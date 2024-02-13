From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] clamav: 1.2.1 -> 1.2.2
Date: Tue, 13 Feb 2024 21:16:36 +0000
Message-ID: <288016.r1878933992@nixpkgs.nixlore.dev>
In-Reply-To: <288016@nixpkgs.nixlore.dev>
References: <288016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288016#pullrequestreview-1878933992
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Deployed on my x86_64, looks OK.

The Darwin x86_64 failure is not introduced by this change: https://hydra.nixos.org/build/241224134

Result of `nixpkgs-review pr 288016` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- clamav
- clamtk
- clamtk.man

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
