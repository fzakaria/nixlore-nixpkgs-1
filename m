From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: fix cross
Date: Sun, 17 Nov 2024 06:59:41 +0000
Message-ID: <356548.r2440867998@nixpkgs.nixlore.dev>
In-Reply-To: <356548@nixpkgs.nixlore.dev>
References: <356548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356548#pullrequestreview-2440867998
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `emulator{,Available}` would provide more functionality in some cross‐compilation scenarios (see e.g. the `jujutsu` package), but this should fix the build.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
