From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.10.3 -> 1.11.1
Date: Mon, 23 Jun 2025 09:09:31 +0000
Message-ID: <321154.r2949287242@nixpkgs.nixlore.dev>
In-Reply-To: <321154@nixpkgs.nixlore.dev>
References: <321154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321154#pullrequestreview-2949287242
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build failure on Darwin is gone; built `libgcrypt` on all four platforms and `libgcrypt.passthru.tests` on a Linux machine.

Reviewed-by: wegank <wegank@users.noreply.github.com>
