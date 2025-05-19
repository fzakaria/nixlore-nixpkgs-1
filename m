From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conky: 1.19.6 -> 1.22.1, fix cross and docs, and modernize
Date: Mon, 19 May 2025 19:00:48 +0000
Message-ID: <400497.r2851733206@nixpkgs.nixlore.dev>
In-Reply-To: <400497@nixpkgs.nixlore.dev>
References: <400497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400497#pullrequestreview-2851733206
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

deployed native and x86_64-linux -> aarch64-multiplatform cross; working well.

do note the update may require some manual changes to `~/.config/conky/conky.conf`. for example if using wayland _without_ the Xwayland compatibility layer, `out_to_x = false` is now _required_.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
