From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove code for macOS < 11
Date: Thu, 21 Nov 2024 16:51:10 +0000
Message-ID: <357793.r2452086043@nixpkgs.nixlore.dev>
In-Reply-To: <357793@nixpkgs.nixlore.dev>
References: <357793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357793#pullrequestreview-2452086043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is correct. `Security` and `darwin.apple_sdk.libs.sandbox` can and should go too, although it might make sense do that in a separate backported PR to reduce backport conflicts.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
