From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/stdenv/darwin:_move_bootstrap_files_defini?= =?utf-8?q?tions_to_bootstrap-fil=E2=80=A6?=
Date: Sun, 28 Jan 2024 22:52:07 +0000
Message-ID: <284628.r1847647125@nixpkgs.nixlore.dev>
In-Reply-To: <284628@nixpkgs.nixlore.dev>
References: <284628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284628#pullrequestreview-1847647125
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-instantiate . -A stdenv` returns the same paths for aarch64- and x86_64-darwin before and after cherry-picking this PR onto master. More alignment with Linux is usually a good thing. LGTM

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
