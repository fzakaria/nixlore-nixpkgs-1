From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbguard-notifier: set meta.mainProgram
Date: Tue, 25 Feb 2025 07:36:40 +0000
Message-ID: <384735.r2639856279@nixpkgs.nixlore.dev>
In-Reply-To: <384735@nixpkgs.nixlore.dev>
References: <384735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384735#pullrequestreview-2639856279
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

According to the nixpkgs docs on `meta.mainProgram`, the attribute is mainly for `nix run` usage so I'm also not entirely sure if this should rather point to the daemon or the cli executable. I'm personally not using the cli.

> Anyway, when using lib.getExe right now, it points to usbguard-notifier, so this behavior will not change.

IMHO users of this package will probably add it to their path anyway to have the cli available if they need it. As this PR would only silence the warning and as noted won't change any behavior, I'm in favor of this change.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
