From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ldso: avoid instance of nixpkgs
Date: Tue, 13 Feb 2024 11:24:37 +0000
Message-ID: <288509.c1941278237@nixpkgs.nixlore.dev>
In-Reply-To: <288509@nixpkgs.nixlore.dev>
References: <288509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288509#issuecomment-1941278237
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the same error, but my issue can be reproduced by setting

`nixpkgs.hostPlatform.config = "x86_64-unknown-linux-musl";`

The exact error is described here: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1926555865
