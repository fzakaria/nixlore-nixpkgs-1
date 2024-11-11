From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: revert boot-breaking systemd-boot change
Date: Mon, 11 Nov 2024 22:39:05 +0000
Message-ID: <355290.r2428279935@nixpkgs.nixlore.dev>
In-Reply-To: <355290@nixpkgs.nixlore.dev>
References: <355290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355290#pullrequestreview-2428279935
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. There was a conflict in the revert, so I double checked that you've resolved it correctly just in case. I've also built `systemdMinimal` with this and it builds ok. Thanks!

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
