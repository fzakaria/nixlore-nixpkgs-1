From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: follow symlinks in completion generation
Date: Fri, 04 Jul 2025 03:20:07 +0000
Message-ID: <420942.r2985291910@nixpkgs.nixlore.dev>
In-Reply-To: <420942@nixpkgs.nixlore.dev>
References: <420942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420942#pullrequestreview-2985291910
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM.  Tried `find /etc/fish/generated_completions -type f` which doesn't find inner files but `find -L /etc/fish/generated_completions -type f` does.  So it's helpful if /share/man is a symlink to the unwrapped derivation.

Reviewed-by: Prince213 <Prince213@users.noreply.github.com>
