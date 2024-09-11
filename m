From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Wed, 11 Sep 2024 19:34:07 +0000
Message-ID: <338181.c2344551200@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2344551200
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that using `/var/tmp` instead of `/tmp` would be a change I'd rather see in Nix rather than NixOS, if only so that nix's builtin behavior is correct by default, even when `TMPDIR` isn't set.
