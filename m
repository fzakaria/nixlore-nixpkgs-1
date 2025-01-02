From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/kmonad: create determinate symlinks
Date: Thu, 02 Jan 2025 20:31:16 +0000
Message-ID: <370329.c2568341723@nixpkgs.nixlore.dev>
In-Reply-To: <370329@nixpkgs.nixlore.dev>
References: <370329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370329#issuecomment-2568341723
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the backport failure was because of the format commit, maybe we should add a commit to format the file so that future backports won't fail as well?
