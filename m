From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemd missing explicit openssl dependency
Date: Tue, 07 Jan 2025 02:56:03 +0000
Message-ID: <369446.c2574295643@nixpkgs.nixlore.dev>
In-Reply-To: <369446@nixpkgs.nixlore.dev>
References: <369446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369446#issuecomment-2574295643
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked your commit from https://github.com/NixOS/nixpkgs/pull/370076 and my configuration now builds without needing `overrideAttrs` on `buildInputs` anymore, and I was also able to disable `withGcrypt`. So I consider this resolved. Thanks!
