From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi2d: add libGL to LD_LIBRARY_PATH
Date: Mon, 30 Sep 2024 19:23:55 +0000
Message-ID: <345579.r2338401948@nixpkgs.nixlore.dev>
In-Reply-To: <345579@nixpkgs.nixlore.dev>
References: <345579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345579#pullrequestreview-2338401948
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems like a X11 <-> wayland difference.

Checked with both i3 and sway.
On i3, launching worked without this change, but sway crashed as mentioned.

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
